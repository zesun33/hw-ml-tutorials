"""Check documentation links and source paths without EDA/GPU hardware."""
import re
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
files = sorted(ROOT.glob('*.md')) + sorted((ROOT / 'lessons').glob('*.md'))
for directory in ['resources', 'courses']:
    files += sorted((ROOT / directory).rglob('*.md'))
for file in files:
    for target in re.findall(r'\]\(([^)]+)\)', file.read_text()):
        if '://' in target or target.startswith(('mailto:', '#')):
            continue
        path = (file.parent / target.split('#', 1)[0]).resolve()
        if not path.exists():
            raise SystemExit(f'{file.relative_to(ROOT)}: missing link {target}')
for source in ['event_counter.v', 'broken_counter.v', 'blocking_counter.v']:
    assert (ROOT / 'examples/event-counter/rtl' / source).is_file()
assert len(list((ROOT / 'lessons').glob('*.md'))) >= 6
print(f'PASS: {len(files)} documentation files and all local links')
