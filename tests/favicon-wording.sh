#!/usr/bin/env bash
# favicon-wording.sh: the kit's Markdown says what `kit.py favicons` does to a faint icon, as CHANGELOG.md does: its mark is made
# lighter or darker and its background stays as faint as it was. No *.md under skills/, nor README.md, says its contrast is raised
# or lifted; SKILL.md's favicon line and each pack's say "lighter or darker". Markdown only: kit.py's own code matches the pattern.
# Runs offline and needs nothing. Usage: tests/favicon-wording.sh
set -uo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
cd "$here" || { echo "  FAIL  no plugin folder"; exit 1; }
passed=0 failed=0
ok() { passed=$((passed + 1)); echo "  ok    $1"; }
bad() { failed=$((failed + 1)); echo "  FAIL  $1"; }

old="(rais|lift)[a-z]* [a-z' ]*contrast|contrast (is |was )?raised"
hits=$(grep -rniE --include='*.md' "$old" skills README.md)
case $? in
  1) ok "no Markdown says a favicon's contrast is raised or lifted" ;;
  0) bad "Markdown still says contrast is raised or lifted:"; printf '%s\n' "$hits" | sed 's/^/        /' ;;
  *) bad "could not search skills/ and README.md" ;;
esac

# says FILE LINE-START: the line of FILE starting so is there and says "lighter or darker".
says() {
  if grep "^$2" "$1" 2>/dev/null | grep -qi 'lighter or darker'; then ok "$1: the favicon line says lighter or darker"
  else bad "$1: no favicon line saying lighter or darker"; fi
}
says skills/kit/SKILL.md 'favicon-48\.png and favicon-32\.png:'
for pack in drop-cloth-splatter fine-stipple night-pointillist silk-and-script type-card; do
  says "skills/kit/packs/$pack.md" 'Not generated: `kit\.py favicons`'
done

echo "$passed passed, $failed failed"
[ "$failed" -eq 0 ]
