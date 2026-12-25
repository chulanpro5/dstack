#!/bin/sh
# secrets.sh lock | unlock
# unlock uses SECRETS_IDENTITY (a private key), else ~/.ssh/id_ed25519, else ~/.ssh/id_rsa.
set -eu
umask 077
cd "$(dirname "$0")"

case "${1:-}" in
lock)
  for f in *; do
    case "$f" in README.md | recipients.txt | secrets.sh | *.age | *.tmp) continue ;; esac
    [ -f "$f" ] || continue
    age -R recipients.txt -o "$f.age.tmp" "$f"
    mv "$f.age.tmp" "$f.age"
    echo "locked $f"
  done
  ;;
unlock)
  id="${SECRETS_IDENTITY:-}"
  for k in "$HOME/.ssh/id_ed25519" "$HOME/.ssh/id_rsa"; do
    [ -n "$id" ] || [ ! -f "$k" ] || id="$k"
  done
  [ -n "$id" ] || { echo "No key found. Set SECRETS_IDENTITY=<private key>." >&2; exit 1; }
  for f in *.age; do
    [ -f "$f" ] || continue
    out="${f%.age}"
    if [ "$out" -nt "$f" ]; then
      echo "kept $out (newer than $f; lock it, or delete it to unlock again)"
      continue
    fi
    age -d -i "$id" -o "$out.tmp" "$f"
    mv "$out.tmp" "$out"
    echo "unlocked $out"
  done
  ;;
*)
  echo "usage: secrets.sh lock | unlock" >&2
  exit 1
  ;;
esac
