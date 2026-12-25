#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

git remote add origin https://github.com/harys-rifai/myJarvis.git 2>/dev/null || git remote set-url origin https://github.com/harys-rifai/myJarvis.git
git branch -M main
git push -u origin main