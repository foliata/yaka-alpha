#!/usr/bin/env bash
# Remembers what is published, so the next scheduled run can skip it.
set -euo pipefail

jq -n --arg branch "$BRANCH" --arg commit "$COMMIT" '{$branch, $commit}' >build.json
git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
git add build.json
if git diff --cached --quiet; then
  exit 0
fi
git commit -m "build: $BRANCH@${COMMIT::7}"
git push
