[CmdletBinding()]
param(
    [switch]$Apply,
    [switch]$UseOverride,
    [ValidateRange(1024,1048576)][int]$MaxBytes = 32768
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false,$true)
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root 'AGENTS.md'
$manifest = Join-Path $root 'SHA256SUMS.txt'
$entry = @(Get-Content -LiteralPath $manifest | Where-Object { $_ -match '^[a-f0-9]{64}  AGENTS\.md$' })
if ($entry.Count -ne 1) { throw 'Expected exactly one AGENTS.md checksum.' }
$expected = ($entry[0] -split '  ',2)[0]
$actual = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actual -cne $expected) { throw 'AGENTS.md checksum mismatch. Review repository and manifest.' }
$body = [IO.File]::ReadAllText($source,$utf8).TrimEnd([char]13,[char]10)
if ($body -notmatch 'default to L4 Delegated Agent' -or $body -notmatch 'ZAOP-R12') {
    throw 'Unexpected ZAOP configuration; review AGENTS.md.'
}
$homeDir = if ($env:CODEX_HOME) { [IO.Path]::GetFullPath($env:CODEX_HOME) } else { Join-Path $HOME '.codex' }
$normal = Join-Path $homeDir 'AGENTS.md'
$override = Join-Path $homeDir 'AGENTS.override.md'
$overrideActive = (Test-Path -LiteralPath $override -PathType Leaf) -and -not [string]::IsNullOrWhiteSpace([IO.File]::ReadAllText($override,$utf8))
if ($overrideActive -and -not $UseOverride) {
    throw "An active AGENTS.override.md takes precedence. Review it; use -UseOverride only if you want to manage the active override."
}
if ($UseOverride -and -not $overrideActive) { throw '-UseOverride requires an existing nonempty override.' }
$target = if ($UseOverride) { $override } else { $normal }
$exists = Test-Path -LiteralPath $target -PathType Leaf
$old = if ($exists) { [IO.File]::ReadAllText($target,$utf8) } else { '' }
$start = '<!-- ZAOP-MANAGED-BEGIN -->'
$end = '<!-- ZAOP-MANAGED-END -->'
if ($body.Contains($start) -or $body.Contains($end)) { throw 'Source contains reserved markers.' }
$block = $start + "`n" + $body + "`n" + $end + "`n"
$startCount = [regex]::Matches($old,[regex]::Escape($start)).Count
$endCount = [regex]::Matches($old,[regex]::Escape($end)).Count
$pattern = '(?ms)^<!-- ZAOP-MANAGED-BEGIN -->\r?\n.*?^<!-- ZAOP-MANAGED-END -->[ \t]*(?:\r?\n|$)'
if ($startCount -eq 1 -and $endCount -eq 1) {
    $match = [regex]::Match($old,$pattern)
    if (-not $match.Success) { throw 'Malformed managed block. Back up and review manually.' }
    $outside = $old.Substring(0,$match.Index) + $old.Substring($match.Index+$match.Length)
    if ($outside -match 'ZAOP-R01|ZAOP v1\.[01]\.0') { throw 'Unmanaged ZAOP instructions found outside the block. Resolve duplicates manually.' }
    $new = $old.Substring(0,$match.Index) + $block + $old.Substring($match.Index+$match.Length)
} elseif ($startCount -eq 0 -and $endCount -eq 0) {
    if ($old -match 'ZAOP-R01|ZAOP v1\.[01]\.0') { throw 'Existing unmanaged ZAOP detected. Back up and migrate the old block manually before syncing.' }
    $separator = if ($old.Length -eq 0) { '' } else { "`n`n" }
    $new = $old + $separator + $block
} else { throw 'Duplicate or missing ZAOP markers. No changes made.' }
$bytes = $utf8.GetByteCount($new)
if ($bytes -gt $MaxBytes) { throw "Target would be $bytes bytes; above configured limit $MaxBytes. Review Codex project_doc_max_bytes and existing instructions." }
Write-Output "Profile: ZAOP v1.1.0 / L4"
Write-Output "Source SHA256: $actual"
Write-Output "Target: $target"
Write-Output "Result bytes: $bytes"
if ($bytes -gt 24576) { Write-Warning 'Global instructions use much of the usual 32 KiB combined instruction budget. Check project instructions too.' }
if ($exists -and $old -ceq $new) { Write-Output 'Already synchronized. No changes.'; return }
if (-not $Apply) { Write-Output 'Preview only. Rerun with -Apply to write; existing content will be backed up.'; return }
[IO.Directory]::CreateDirectory($homeDir) | Out-Null
$suffix = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N')
$temp = Join-Path $homeDir ('.zaop-sync-' + $suffix + '.tmp')
$backup = $target + '.zaop-' + $suffix + '.bak'
try {
    [IO.File]::WriteAllText($temp,$new,$utf8)
    if ($exists) {
        if ([IO.File]::ReadAllText($target,$utf8) -cne $old) { throw 'Target changed during sync; rerun after reviewing.' }
        [IO.File]::Replace($temp,$target,$backup)
        Write-Output "Backup: $backup"
    } else {
        [IO.File]::Move($temp,$target)
    }
    if ([IO.File]::ReadAllText($target,$utf8) -cne $new) { throw 'Post-write verification failed. Inspect target and backup.' }
    Write-Output 'Local file verified. Restart Codex; ask it to report active instruction sources and ZAOP autonomy.'
} finally {
    if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force }
}
