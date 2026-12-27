#!/usr/bin/env bash
# Reports the latest push to foliata/yaka that passed its checks, unless it is already published.
set -euo pipefail

run=$(gh api 'repos/foliata/yaka/actions/workflows/alpha.yml/runs?event=push&status=success&per_page=1' --jq '.workflow_runs[0] // {}')
commit=$(jq -r '.head_sha // empty' <<<"$run")
if [[ -z "$commit" ]]; then
  echo "还没有通过检查的推送"
  exit 0
fi
if [[ "$GITHUB_EVENT_NAME" == schedule && -f build.json && "$commit" == "$(jq -r .commit build.json)" ]]; then
  echo "$commit 已经发布"
  exit 0
fi
{
  echo "branch=$(jq -r .head_branch <<<"$run")"
  echo "commit=$commit"
} >>"$GITHUB_OUTPUT"
