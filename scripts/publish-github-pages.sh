#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

if [ -n "$(git status --porcelain)" ]; then
  printf '%s\n' '변경 사항을 먼저 커밋한 뒤 다시 실행해 주세요.' >&2
  exit 1
fi

remote=origin
if git remote get-url github >/dev/null 2>&1; then
  remote=github
fi

git push "$remote" HEAD:refs/heads/main
pages_commit=$(git subtree split --prefix=dist HEAD)
git push "$remote" "$pages_commit:refs/heads/gh-pages"

printf '%s\n' 'GitHub Pages 소스를 올렸습니다. GitHub의 Actions에서 배포 결과를 확인하세요.'
