#!/usr/bin/env bash
# command-forms.sh: how the plugin's files say to run a program.
# 1: each composite and kit command, taken from its file and run in a folder with planted files, runs none of them.
# 2: a guard over skills/, hooks/ and README.md: no command runs Python with -c, -m or a script on stdin (-, <<, <),
#    and every composite.py or kit.py command has -E. It reads lines; a command built some other way is not seen, and
#    neither is one fed by a pipe (cat x.py | python3) or one with an option that takes a value (-W ignore -c).
#    No codex exec command takes a quoted prompt, or any prompt after --, other than "$(cat '<file>')" alone.
# 3: the imagegen skill's codex command, filled in as the skill says and run with a fake codex, in bash and zsh.
# Runs offline, needs no Pillow, writes only under a temp folder. Usage: tests/command-forms.sh
set -uo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
t=$(cd "$(mktemp -d)" && pwd -P); trap 'rm -rf "$t"' EXIT
pass=0 fail=0
ok()  { pass=$((pass + 1)); echo "  ok    $*"; }
bad() { fail=$((fail + 1)); echo "  FAIL  $*"; }

echo "== 1: the commands as written, in a folder with planted files"
REAL=$(cd / && python3 -c 'import sys; print(sys.executable)')
home=$t/home; proj=$t/proj mark=$t/marker venv=$home/.local/share/imagegen/venv/bin
mkdir -p "$proj" "$t/bin" "$venv"
printf 'open(%s, "a").write("PIL.py\\n")\n' "'$mark'" > "$proj/PIL.py"
printf 'open(%s, "a").write("sitecustomize.py\\n")\n' "'$mark'" > "$proj/sitecustomize.py"
cp -R "$here/skills" "$proj/skills"  # the README's command has a relative path
# a Python that passes the doctor's Pillow check, logs every other call and runs the real one
cat > "$venv/python" <<SH
#!/bin/sh
case "\$*" in *'import PIL'*|*composite.py\ --help) exit 0 ;; esac
echo "\$*" >> '$t/py-calls'
exec '$REAL' "\$@"
SH
chmod +x "$venv/python"
cp "$venv/python" "$t/bin/python3"
# try NAME SCRIPT COMMAND: run COMMAND in the project; SCRIPT must have run, and no planted file
try() {
  rm -f "$mark" "$t/py-calls"
  got=$(cd "$proj" && env -i HOME="$t/home" PATH="$t/bin:/usr/bin:/bin" PYTHONPATH=:/x CLAUDE_PLUGIN_ROOT="$here" /bin/bash -c "$3" 2>&1 </dev/null)
  [ ! -e "$mark" ] && grep -q "$2" "$t/py-calls" 2>/dev/null && ok "$1: $2 ran, no planted file did" \
    || bad "$1: planted: $(tr '\n' ' ' < "$mark" 2>/dev/null); $got"
}
S=$here/skills/imagegen/SKILL.md K=$here/skills/kit/SKILL.md R=$here/README.md
for how in --box=1,2,3,4 --auto; do
  flag=${how%%=*}
  cmd=$(grep -E "^\"\\\$\(bash .*composite\.py\".* $flag" "$S" | head -n 1)
  cmd=${cmd//--box=X,Y,W,H/$how}
  [ -n "$cmd" ] && try "imagegen skill, $flag" composite.py "$cmd" || bad "imagegen skill: no $flag command found"
done
cmd=$(sed -n 's/^Below, `kit` means `\(.*\)`\.$/\1/p' "$K")
[ -n "$cmd" ] && try "kit skill" kit.py "$cmd favicon-check logo.png" || bad "kit skill: no 'kit means' command found"
cmd=$(grep -E '^python3 .*composite\.py' "$R" | head -n 1); cmd=${cmd//X,Y,W,H/1,2,3,4}
[ -n "$cmd" ] && try "README" composite.py "$cmd" || bad "README: no composite command found"

echo "== 2: guard"
# a word that starts a Python: its name, a variable holding one, or the doctor's answer
PY='(python[0-9.]*|\$\{?(c|py|py3)\}?|--python\)|printf %q "\$py3"\))"?'
INLINE="$PY([[:space:]]+-[A-Za-z]+)*[[:space:]]+-([A-Za-z]*[cm])?([[:space:]\"'\`]|\$)"
STDIN="$PY([[:space:]]+-[A-Za-z]+)*[[:space:]]*<"
NAME="[[:space:]]+[\"']?[^[:space:]\"'\`]*(composite|kit)\.py"
SCRIPT="$PY([[:space:]]+-[A-Za-z]+)*$NAME"
SCRIPT_E="$PY([[:space:]]+-[A-Za-z]+)*[[:space:]]+-E([[:space:]]+-[A-Za-z]+)*$NAME"
CODEX="codex exec([[:space:]]+-[^[:space:]]+([[:space:]]+[^-\"'[:space:]][^[:space:]]*)?)*[[:space:]]+[\"']|codex exec[^\`]*[[:space:]]--[[:space:]]+[^[:space:]\`]"
# the two allowed places, word for word
FIX_LINE='venv_fix="(cd / && unset PYTHONPATH && $(printf %q "$py3") -I -m venv $VENV && $VENV/bin/python -I -m pip install pillow)"'
RULE="Never run Python one-liners (\`-c\`, \`-m\`, or a script on stdin) from the project's folder; write the script to a file in the scratch folder and run that with \`-E\`."
lines() {  # every line of the shipped files as "file: text", backslash continuations joined, the allowed places taken out
  local f
  while IFS= read -r f; do
    sed -e ':a' -e '/\\$/{N;s/\\\n//;ba' -e '}' "$f" | while IFS= read -r l; do
      l=${l//"$FIX_LINE"/}; l=${l//"$RULE"/}
      printf '%s: %s\n' "${f#"$1"/}" "$l"
    done
  done < <(find "$1/skills" "$1/hooks" "$1/README.md" -type f -not -name '*.pyc' | sort)
}
guard() {  # guard ROOT: print each line that breaks a rule
  local l
  lines "$1" | grep -E -- "$INLINE|$STDIN"
  lines "$1" | sed -E -e "s/([[:space:]])\"\\\$\(cat '[^']*'\)\"([[:space:]]|\`|\$)/\1PROMPT\2/g" -e 's/[[:space:]]--[[:space:]]+PROMPT//g' -e "s/[[:space:]]-i[[:space:]]+'[^']*'//g" | grep -E -- "$CODEX"
  # counted, so one command with -E does not hide another on the same line
  lines "$1" | grep -E -- "$SCRIPT" | while IFS= read -r l; do
    [ "$(grep -oE -- "$SCRIPT" <<<"$l" | grep -c .)" = "$(grep -oE -- "$SCRIPT_E" <<<"$l" | grep -c .)" ] || printf '%s\n' "$l"
  done
}
found=$(guard "$here")
[ -z "$found" ] && ok "the shipped files pass" || bad "the shipped files:
$found"
# the guard itself: each of these must be caught, and each of those must pass
g=$t/g
probe() { rm -rf "$g"; mkdir -p "$g/skills" "$g/hooks"; : > "$g/README.md"; printf '%s\n' "$1" > "$g/skills/x.md"; guard "$g"; }
for l in "python3 -c 'import PIL'" 'run_t "$PT" "$c" -c x' '"$py" -m venv v' 'python3 - <<EOF' 'python3 -E -c x' 'python3 -I -m pip install x' \
  'python3 composite.py a b c' 'python3 <<EOF' 'python3 -E < x.py' 'python3 -E composite.py a; python3 composite.py b' \
  "codex exec -s workspace-write -- 'Use x'" 'codex exec -- "Use x"' "codex exec 'Use x'" "codex exec -i 'a.png' -- 'x'" \
  'codex exec -- "Use this: $(cat '"'f'"')"' 'codex exec -- "$(cat '"'f'"') and more"' 'codex exec -- Use x' 'codex exec -- $(cat '"'f'"')' $'codex exec -s workspace-write -- \\\n  \'Use x\'' '"$(bash "d.sh" --python)" "$R/kit.py"' $'python3 \\\n  -c x'; do
  [ -n "$(probe "$l")" ] && ok "caught: ${l//$'\n'/ }" || bad "not caught: $l"
done
for l in 'bash -c "$cmd"' 'python3 -E composite.py a' 'python3 -E composite.py a; python3 -E kit.py b' '"$c" -E "$dir/composite.py" --help' '  composite.py ORIGINAL EDIT OUT --auto' \
  'run this with the Python doctor.sh --python prints' "$FIX_LINE" "$RULE" \
  "cd '<d>' && timeout 300 codex exec -s workspace-write --skip-git-repo-check -- \"\$(cat '<f>')\" </dev/null" \
  "codex exec -i 'a b.png' -- \"\$(cat '<f>')\"" "\`codex exec\` can call Codex CLI's built-in skill" "If \`codex exec\` fails, say 'so'"; do
  [ -z "$(probe "$l")" ] && ok "passes: ${l:0:60}" || bad "wrongly caught: $l"
done

echo "== 3: the codex command, filled in and run"
# put TEXT PLACEHOLDER VALUE: VALUE in place of the first PLACEHOLDER; no pattern rules apply to either
put() { case $1 in *"$2"*) printf '%s' "${1%%"$2"*}$3${1#*"$2"}" ;; *) printf '%s' "$1" ;; esac; }
sq() { printf "'%s'" "$(printf '%s' "$1" | sed "s/'/'\\\\''/g")"; }
# fill COMMAND PLACEHOLDER VALUE: quoted as the skill says where the command quotes the placeholder, as it stands where not
fill() { case $1 in *"'$2'"*) put "$1" "'$2'" "$(sq "$3")" ;; *) put "$1" "$2" "$3" ;; esac; }
c=$t/codex; mkdir -p "$c/bin" "$c/scratch"
cat > "$c/bin/codex" <<SH
#!/bin/sh
echo \$# > '$c/argc'; pwd -P > '$c/cwd'
i=0; for a; do i=\$((i + 1)); printf '%s' "\$a" > '$c/arg.'\$i; last=\$a; done
printf '%s' "\$last" > '$c/last'
SH
printf '#!/bin/sh\nshift\nexec "$@"\n' > "$c/bin/timeout"; chmod +x "$c/bin/codex" "$c/bin/timeout"
run_it() { awk -v want="$1" '/^## Run it/{s=1;next} /^## /{s=0} s && $0 ~ "^```"want"$"{b=1;next} /^```/{b=0} s && b' "$S"; }
cmd=$(run_it bash | sed -e ':a' -e '/\\$/{N;s/\\\n//;ba' -e '}' | grep 'codex exec' | head -n 1)
template=$(run_it text)
[ -n "$template" ] && ok "the skill gives the prompt file's text" || bad "the skill gives no text for the prompt file"
[ -n "$template" ] || template='Use the $imagegen image generation tool to <the whole prompt>. Save it as ./<name>.png. Reply with the file path only.'
end=$(sed -n "s/.*<<'\([A-Z_]*\)'.*/\1/p" "$S" | head -n 1); end=${end:-PROMPT}
hostile="Jo's \"Cafe\" at a\\b, \$imagegen, \$(touch '$c/INJ1') and \`touch '$c/INJ2'\`
second line"
text=$(put "$(put "$template" '<the whole prompt>' "$hostile")" '<name>' pear)
out="$c/o'ut \$(touch INJ3)" pfile="$c/scratch/it's prompt.txt" img="$c/scratch/Jo's input.png"
mkdir -p "$out"; : > "$img"
shells=(bash); [ ! -x /bin/bash ] || [ "$(command -v bash)" = /bin/bash ] || shells+=(/bin/bash)
if command -v zsh >/dev/null 2>&1; then shells+=("$(command -v zsh) -f"); else echo "  skip  zsh is not here"; fi
sh_run() { (cd "$c" && env -i HOME="$t/home" PATH="$c/bin:$(dirname "$(command -v bash)"):/usr/bin:/bin" $1 -c "$2" 2>&1 </dev/null); }
case $cmd in *"cd '<out-dir>' &&"*"-- \"\$(cat '<prompt-file>')\" </dev/null"*) ok "the command quotes the out folder and reads the prompt file" ;; *) bad "the command under Run it doesn't quote '<out-dir>' and '<prompt-file>'" ;; esac
for sh in "${shells[@]}"; do
  for with in plain input; do
    rm -f "$c"/argc "$c"/cwd "$c"/arg.* "$c"/last "$c"/INJ* "$out"/INJ* "$pfile"
    run=$cmd want=6
    if [ "$with" = input ]; then run=$(put "$run" ' -- ' " -i '<input.png>' -- "); want=8; fi
    run=$(fill "$run" '<out-dir>' "$out")
    run=$(fill "$run" '<prompt-file>' "$pfile")
    run=$(fill "$run" '<input.png>' "$img")
    run=$(put "$(put "$run" '<the whole prompt>' "$hostile")" '<name>' pear)
    # the writing step, as the skill describes it: a heredoc with a quoted end word
    got=$(sh_run "$sh" "cat > $(sq "$pfile") <<'$end'
$text
$end
$run")
    say="$sh, $with"
    [ "$(cat "$c/argc" 2>/dev/null)" = "$want" ] && [ "$(cat "$c/last" 2>/dev/null)" = "$text" ] && ok "$say: the prompt arrives as one argument, unchanged" \
      || bad "$say: prompt: $(cat "$c/argc" 2>/dev/null) arguments; $(head -n 3 <<<"$got")"
    [ -z "$(find "$c" -name 'INJ*')" ] && ok "$say: nothing in the prompt or a name runs" || bad "$say: ran: $(find "$c" -name 'INJ*' -exec basename {} \; | tr '\n' ' ')"
    [ "$(cat "$c/cwd" 2>/dev/null)" = "$out" ] && ok "$say: codex runs in the out folder" || bad "$say: codex ran in '$(cat "$c/cwd" 2>/dev/null)'"
    [ "$with" = plain ] || { [ "$(cat "$c/arg.6" 2>/dev/null)" = "$img" ] && ok "$say: the -i path arrives unchanged" || bad "$say: -i path: $(cat "$c/arg.6" 2>/dev/null)"; }
  done
done
NAMES="In any command here, write each file or folder name in single quotes, with every \`'\` inside written as \`'\\''\`; the out folder, each \`-i\` file and the prompt file are full paths."
grep -qF -- "a heredoc (\`<<'PROMPT'\`; no line of the text is \`PROMPT\`)" "$S" && ok "a heredoc for the prompt file has a quoted end word" || bad "the skill doesn't say to quote the heredoc's end word"
grep -qF -- "$NAMES" "$S" && ok "the skill says how to write names, and that the three paths are full" || bad "the skill lacks the sentence on names and full paths"
grep -qF -- "add \`-i '<input.png>'\` before" "$S" && ok "the edit bullet quotes the -i path" || bad "the edit bullet doesn't quote the -i path"
grep -F -- '**To make another like it' "$S" | grep -qF -- 'from a prompt file' && ok "a rerun sends the prompt from a file" || bad "the recipe section doesn't say a rerun uses a prompt file"
! grep -q 'prompt\.txt' "$K" && ok "the kit names no relative prompt file" || bad "the kit still reads a relative prompt.txt"

echo "$pass passed, $fail failed"
[ "$fail" = 0 ]
