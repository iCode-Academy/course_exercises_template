#!/usr/bin/env bash
# Only for newly generated public course repositories.
set -euo pipefail
repo="iCode-Academy/${1:?Supply the new course repository name}"
[[ "$1" =~ ^[a-z0-9_]+$ ]]
[[ "$(gh api "repos/$repo" --jq '[.visibility,.default_branch,.permissions.admin]|join(" ")')" == "public main true" ]]
[[ "$(gh api "repos/$repo/branches/main" --jq .protected)" == false ]] || { echo "Existing protection detected. Review manually."; exit 1; }
gh api "repos/$repo/contents/.github/workflows/exercises.yml" --silent
gh api -X PUT "repos/$repo/branches/main/protection" --input - <<'JSON'
{
  "required_status_checks":{"strict":true,"checks":[{"context":"Exercise tests","app_id":15368}]},
  "enforce_admins":true,
  "required_pull_request_reviews":{"required_approving_review_count":0},
  "restrictions":null,"allow_force_pushes":false,"allow_deletions":false
}
JSON
