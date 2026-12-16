"""Generate standalone profiles and the SHA-256 manifest. Use --check in review."""
import argparse
import hashlib
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--check', action='store_true')
check = parser.parse_args().check
sources = 'CONSTITUTION RULES GOVERNANCE workflows/SOP evaluation/QUALITY_GATE workflows/KNOWLEDGE workflows/CONTINUOUS_IMPROVEMENT COMMANDS engineering/ENGINEERING engineering/VERIFICATION'.split()
parts = [(root / (name + '.md')).read_text(encoding='utf8').strip() for name in sources]
for part, prefix, count in [(parts[1], 'R', 12), (parts[-2], 'ENG-', 6)]:
    ids = re.findall(r'^## ZAOP-' + prefix + r'(\d+) - ', part, re.M)
    if ids != [f'{i:02}' for i in range(1, count+1)]:
        raise SystemExit(f'Check rule sequence in {prefix}: {ids}')

body = """# ZAOP v1.1.0 - Agent instructions

Follow the user’s language and default to L4 Delegated Agent within granted authority. Lead with results. Report material assumptions, evidence, risks, limitations and unfinished work. Avoid flattery and repetition.

""" + '\n\n'.join(parts) + '\n'
front = """---
trigger: always_on
description: "ZAOP v1.1.0 core guidance and engineering standards for software tasks."
---

"""
outputs = {'AGENTS.md': body, 'adapters/codex/AGENTS.md': body,
           'adapters/antigravity/zaop.md': front + body}
if len(body.encode()) > 32768:
    raise SystemExit('Codex profile exceeds the default sync budget')
files = list(outputs) + [name+'.md' for name in sources] + [
    '.gitattributes','README.md','CHANGELOG.md','evaluation/EVALUATION_TEMPLATE.md',
    'learning/LEARNING_RECORD_TEMPLATE.md','scripts/build_agents.py','scripts/Sync-Codex.ps1',
    'ZAOP-v1.1.0-EN.pdf','ZAOP-v1.1.0-EN.docx']
manifest = []
for name in sorted(files):
    data = outputs[name].encode() if name in outputs else (root/name).read_bytes()
    manifest.append(hashlib.sha256(data).hexdigest() + '  ' + name)
outputs['SHA256SUMS.txt'] = '\n'.join(manifest)+'\n'
for name, content in outputs.items():
    target = root/name
    if check:
        if not target.exists() or target.read_bytes() != content.encode():
            raise SystemExit(f'Stale {name}. Run python scripts/build_agents.py')
    else:
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content.encode())
print(f'ZAOP profiles: {len(body.encode())} bytes. Manifest: {len(files)} entries.')
