#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v gh >/dev/null || { echo "Install GitHub CLI and run gh auth login first."; exit 1; }
owner=$(gh api --hostname github.com user --jq .login)
repo="$owner/pages-starter"
if ! git remote get-url origin >/dev/null 2>&1; then
  GH_HOST=github.com gh repo create "$repo" --public --source=. --remote=origin
fi
case "$(git remote get-url --push origin)" in
  "https://github.com/$repo"|"https://github.com/$repo.git"|"git@github.com:$repo.git") ;;
  *) echo "Unexpected origin for $repo. Stopping."; exit 1 ;;
esac
git push -u origin main
endpoint="repos/$repo/pages"
if gh api --hostname github.com "$endpoint" >/dev/null 2>&1; then
  method=PUT
else
  method=POST
fi
gh api --hostname github.com -X "$method" "$endpoint" -f build_type=legacy -f 'source[branch]=main' -f 'source[path]=/docs'
gh api --hostname github.com "$endpoint" --jq .html_url
