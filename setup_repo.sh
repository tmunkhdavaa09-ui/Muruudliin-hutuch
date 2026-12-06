#!/usr/bin/env bash
# Хэрэглээ: ./setup_repo.sh
# Шаардлага: git, GitHub CLI (gh) суулгаж `gh auth login` хийсэн байх
set -euo pipefail

REPO_NAME="fastapi-project"
OWNER="YOUR_USERNAME_OR_ORG"      # өөрийн username эсвэл organization
VISIBILITY="--private"            # --public болгож болно
PERMISSION="push"                 # pull | triage | push | maintain | admin

# Нэмэх гишүүдийн GitHub username-ууд
MEMBERS=(
  "member1"
  "member2"
  "member3"
)

git init -b main
git add .
git commit -m "Initial commit: FastAPI project skeleton"

gh repo create "$OWNER/$REPO_NAME" $VISIBILITY --source=. --remote=origin --push

for user in "${MEMBERS[@]}"; do
  gh api -X PUT "repos/$OWNER/$REPO_NAME/collaborators/$user" -f permission="$PERMISSION" >/dev/null
  echo "Invited: $user"
done
echo "Done: https://github.com/$OWNER/$REPO_NAME"
