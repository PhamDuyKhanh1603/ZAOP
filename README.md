# Zhao AI Operating Principles

ZAOP v1.1.0 | Owner: Zhao (Pham Duy Khanh) | Approved December 16, 2026 | Default: L4 Delegated Agent

ZAOP defines how an AI agent plans work, verifies results and escalates consequential decisions. The L4 profile applies within the authority delegated for each task.

Start with [the PDF handbook](ZAOP-v1.1.0-EN.pdf) or [the editable Word edition](ZAOP-v1.1.0-EN.docx). Use [AGENTS.md](AGENTS.md) for standalone agent guidance.

## Engineering discipline

The [six engineering standards](engineering/ENGINEERING.md) and [verification procedure](engineering/VERIFICATION.md) apply to engineering work. The 12 core rules and L4 authority are unchanged.

- Codex uses [AGENTS.md](AGENTS.md). The [portable copy](adapters/codex/AGENTS.md) is identical. Install only one copy.
- Antigravity users can import [zaop.md](adapters/antigravity/zaop.md) as an always-on rule. Replace any overlapping custom rule after reviewing the differences. Verify that the client loaded the last section, Delivery evidence.
- Maintainers should edit the source sections listed in scripts/build_agents.py, refresh the handbooks when guidance changes, run `python scripts/build_agents.py`, then run `python scripts/build_agents.py --check`. Review the diff before committing. The check detects profile drift and checksum changes. Review handbook content separately.

## Repository guide

- [Constitution](CONSTITUTION.md), [rules](RULES.md), [governance](GOVERNANCE.md) and [commands](COMMANDS.md)
- [Execution](workflows/SOP.md), [knowledge](workflows/KNOWLEDGE.md) and [continuous improvement](workflows/CONTINUOUS_IMPROVEMENT.md)
- [Quality gate](evaluation/QUALITY_GATE.md), [evaluation form](evaluation/EVALUATION_TEMPLATE.md) and [learning record](learning/LEARNING_RECORD_TEMPLATE.md)
- [Change log](CHANGELOG.md) and [checksums](SHA256SUMS.txt)

Keep completed records containing personal or confidential information outside this repository.

## Origin

Inspired by Lauren Tan's [All Code Is Slop (Except Mine)](https://www.youtube.com/watch?v=O_zcc6Xl12g). ZAOP is Zhao's own framework. Its effectiveness has not been independently validated.

## Sync Codex on Windows



GitHub is the canonical source for ZAOP v1.1.0 with Zhao's approved L4 profile. GitHub does not automatically update ChatGPT memory or the local Codex configuration.

### First use

Open PowerShell with the same Windows user that runs Codex, and use Git for Windows.

```powershell
git clone https://github.com/PhamDuyKhanh1603/ZAOP.git
cd ZAOP
.\scripts\Sync-Codex.ps1
.\scripts\Sync-Codex.ps1 -Apply
```

First run is a preview, second applies. Review the script before running. The script checks the SHA-256 manifest, honors CODEX_HOME, preserves existing instructions outside the managed block, backs up existing files, and verifies the result. It refuses malformed/duplicate markers, unmanaged ZAOP copies, and active overrides unless explicitly directed with `-UseOverride`. It never changes sandbox, approval, or authentication settings.

### Update

```powershell
git pull --ff-only
.\scripts\Sync-Codex.ps1
.\scripts\Sync-Codex.ps1 -Apply
```

Restart Codex and ask: "ZAOP: AUDIT — report active instruction files, framework version, and default autonomy. Distinguish verified file content from inference."

If Codex uses WSL or another profile, install for that runtime instead; Windows file synchronization is not automatically shared with WSL. If local execution policy blocks the script, review your organization's policy; do not disable security controls to run it. If rollback is needed, review and restore the backup path printed by the script.

The handbook is a reference snapshot; AGENTS.md is the operational instruction file. Version 1.1.0 adds engineering guidance under the existing L4 profile. Verify deployment on each machine. The PowerShell script has not been executed on Windows in the authoring environment.
