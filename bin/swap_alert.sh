#!/usr/bin/env sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && quiet=1
used="$(awk '/SwapTotal/{t=$2} /SwapFree/{f=$2} END{print t-f}' /proc/meminfo 2>/dev/null || echo 0)"
while IFS= read -r line; do
  case "$line" in *memswap_limit:*) lim="${line##*: }" ;;
    *) continue ;; esac
  [ "$quiet" -eq 0 ] && printf '%s\t%s\n' "$lim" "$used"
done