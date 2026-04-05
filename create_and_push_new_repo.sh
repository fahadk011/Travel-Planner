#!/usr/bin/env bash
# Create a new GitHub repository and push this project to it.
# Prerequisite (one time): gh auth login
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

REPO_NAME="${1:-TravelPlanner-iOS}"

if ! gh auth status -h github.com &>/dev/null; then
	echo "Not logged into GitHub. Run first:"
	echo "  gh auth login"
	exit 1
fi

if git remote get-url new-origin &>/dev/null 2>&1; then
	echo "Remote 'new-origin' already exists. Remove it first:"
	echo "  git remote remove new-origin"
	exit 1
fi

USER_LOGIN="$(gh api user -q .login)"
echo "Creating https://github.com/${USER_LOGIN}/${REPO_NAME} ..."

gh repo create "${REPO_NAME}" --public \
	--description "iOS travel planner (SwiftUI) — trips, activities, auth, local storage" \
	--source=. \
	--remote=new-origin \
	--push

echo ""
echo "Done. Pushed to remote: new-origin"
echo "  $(git remote get-url new-origin)"
echo ""
echo "Your old remote is still named 'origin' (Travel_Planner-). To use only the new repo:"
echo "  git remote rename origin old-travel-planner"
echo "  git remote rename new-origin origin"
