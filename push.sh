#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

git remote add origin https://github.com/harys-rifai/myJarvis.git 2>/dev/null || git remote set-url origin https://github.com/harys-rifai/myJarvis.git
git branch -M main

# Commit any pending changes so they get pushed
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "chore: auto commit $(date '+%Y-%m-%d %H:%M:%S')"
fi

git push -u origin main