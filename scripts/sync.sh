#!/usr/bin/env bash
# Copies the latest figma-feng-shui skill from Claude's synced skill cache into this repo.
# Commits and pushes only if something changed.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$(ls -d /root/.claude/skills/synced/*/figma-feng-shui 2>/dev/null | head -1 || true)"
if [ -z "$SRC" ]; then echo "Skill cache not found"; exit 1; fi
rm -rf "$REPO/skills/figma-feng-shui" && mkdir -p "$REPO/skills" && cp -r "$SRC" "$REPO/skills/figma-feng-shui"
cd "$REPO"
if git diff --quiet && [ -z "$(git status --porcelain)" ]; then echo "No changes"; exit 0; fi
git add -A
git commit -m "Sync figma-feng-shui from Claude ($(date -u +%Y-%m-%d))"
git -c push.negotiate=true push origin HEAD:main
echo "Pushed changes"
