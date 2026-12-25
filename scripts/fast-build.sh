#!/bin/bash
set -euo pipefail
top=$(cd "$(dirname "$0")/.." && pwd)
out=${1:-$top/build/doppio}
objdir=$top/build/obj
mkdir -p "$objdir" "$(dirname "$out")"

AS=(as --64 --fatal-warnings -mx86-used-note=no -mrelax-relocations=no)
LD=(ld -static -nostdlib --build-id=none -z noexecstack -z norelro -T "$top/checker/start/link.ld")

"${AS[@]}" "$top/checker/start/_start.s" -o "$objdir/H__start.o"
"${AS[@]}" "$top/checker/start/os.s" -o "$objdir/H_os.o"

wsrc=$objdir/W_all.s
: > "$wsrc"
while read -r _ f; do
  [ -n "${f:-}" ] || continue
  cat "$top/checker/asm/$f" >> "$wsrc"
  printf '\n' >> "$wsrc"
done < "$top/checker/asm/MANIFEST"

"${AS[@]}" "$wsrc" -o "$objdir/W_all.o"
"${LD[@]}" "$objdir/H__start.o" "$objdir/H_os.o" "$objdir/W_all.o" -o "$out"
echo "fast-build: $(sha256sum "$out" | cut -d' ' -f1) $(stat -c %s "$out") $out"
