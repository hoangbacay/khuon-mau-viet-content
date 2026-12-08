#!/usr/bin/env sh
# Dong bo skill tu .agents/skills (ban goc, Codex + Antigravity doc)
# sang .claude/skills (Claude Code doc).
# Chay sau moi lan them / sua skill:  sh scripts/sync-skills.sh
set -e

root="$(cd "$(dirname "$0")/.." && pwd)"
src="$root/.agents/skills"
dst="$root/.claude/skills"

[ -d "$src" ] || { echo "Khong tim thay $src" >&2; exit 1; }
mkdir -p "$dst"

for dir in "$src"/*/; do
  name="$(basename "$dir")"
  rm -rf "$dst/$name"
  cp -R "$src/$name" "$dst/$name"
  echo "Da dong bo: $name"
done

# Canh bao skill chi co trong .claude/skills (khong tu xoa)
for dir in "$dst"/*/; do
  name="$(basename "$dir")"
  [ -d "$src/$name" ] || echo "CANH BAO: $name chi co trong .claude/skills. Hay chuyen no vao .agents/skills neu muon giu." >&2
done
