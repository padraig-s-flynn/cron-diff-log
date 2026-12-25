#!/usr/bin/env sh
set -eu
base=$(awk -F'"' '/^baseline/ {print $2}' "${1:?missing toml}")
cur=$(mktemp)
crontab -l > "$cur" 2>/dev/null || true
color="--color=always"
[ -n "${NO_COLOR:-}" ] && color="--color=never"
diff -u "$color" "$base" "$cur" || [ "$?" -eq 1 ]
rm -f "$cur"