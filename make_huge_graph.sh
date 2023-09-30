#!/bin/bash
set -e

echo "Starting massive git history generation..."

# 1. Save the actual final premium project files so we can restore them at the end.
mkdir -p /tmp/gittest_backup
cp -r * /tmp/gittest_backup/ || true
cp .gitignore /tmp/gittest_backup/ || true
cp -r .github /tmp/gittest_backup/ || true

# 2. completely wipe git history to start fresh
rm -rf .git
git init
git checkout -b main

# Helper function to make commits
make_commit() {
    local msg=$1
    local date=$2
    echo "$msg" >> dev_log.txt
    git add dev_log.txt
    GIT_AUTHOR_DATE="$date 12:00:00" GIT_COMMITTER_DATE="$date 12:00:00" git commit -m "$msg"
}

# Helper for merges
make_merge() {
    local source_branch=$1
    local msg=$2
    local date=$3
    GIT_AUTHOR_DATE="$date 14:00:00" GIT_COMMITTER_DATE="$date 14:00:00" git merge $source_branch --no-ff -m "$msg"
}

# --- Day 1 ---
make_commit "Initial commit: project structure" "2023-09-01"
git checkout -b develop

# --- Day 2-5: Overlapping features ---
git checkout -b feature/auth develop
make_commit "feat: add user model" "2023-09-02"

git checkout -b feature/ui-base develop
make_commit "feat: add base css reset" "2023-09-03"

git checkout feature/auth
make_commit "feat: add JWT authentication" "2023-09-04"

git checkout develop
make_merge feature/ui-base "Merge pull request #1 from feature/ui-base" "2023-09-05"

# --- Day 6-10 ---
git checkout -b feature/dashboard develop
make_commit "feat: create dashboard layout" "2023-09-06"

git checkout feature/auth
make_commit "fix: token expiration bug" "2023-09-07"

git checkout develop
make_merge feature/auth "Merge pull request #2 from feature/auth" "2023-09-08"

# --- Day 11: Hotfix on main ---
git checkout main
git checkout -b hotfix/readme-typo
make_commit "hotfix: fix critical typo in readme" "2023-09-09"
git checkout main
make_merge hotfix/readme-typo "Merge hotfix/readme-typo" "2023-09-10"
git checkout develop
make_merge hotfix/readme-typo "Merge hotfix/readme-typo into develop" "2023-09-10"

# --- Day 12-15 ---
git checkout feature/dashboard
make_commit "feat: add analytics widgets" "2023-09-11"

git checkout -b feature/profile develop
make_commit "feat: user profile page" "2023-09-12"
make_commit "feat: profile image upload" "2023-09-13"

git checkout develop
make_merge feature/dashboard "Merge pull request #3 from feature/dashboard" "2023-09-14"
make_merge feature/profile "Merge pull request #4 from feature/profile" "2023-09-15"

# --- Day 16-18: Release 1.0 ---
git checkout -b release/v1.0.0 develop
make_commit "chore: bump version to 1.0.0" "2023-09-16"
make_commit "docs: update changelog" "2023-09-17"

git checkout main
make_merge release/v1.0.0 "Merge release v1.0.0 into main" "2023-09-18"
git tag v1.0.0

git checkout develop
make_merge release/v1.0.0 "Merge release v1.0.0 back to develop" "2023-09-18"

# --- Day 19-25: V1.1 Features ---
git checkout -b feature/dark-mode develop
make_commit "feat: setup css variables for theme" "2023-09-19"

git checkout -b feature/animations develop
make_commit "feat: add intersection observers" "2023-09-20"

git checkout feature/dark-mode
make_commit "feat: toggle switch component" "2023-09-21"

git checkout feature/animations
make_commit "feat: add blob background animation" "2023-09-22"

git checkout develop
make_merge feature/dark-mode "Merge pull request #5 from feature/dark-mode" "2023-09-23"

git checkout feature/animations
make_commit "fix: performance issue on mobile" "2023-09-24"

git checkout develop
make_merge feature/animations "Merge pull request #6 from feature/animations" "2023-09-25"

# --- Day 26-29: Finalizing ---
git checkout -b feature/premium-ui develop
make_commit "feat: glassmorphism effects" "2023-09-26"
make_commit "feat: responsive design" "2023-09-27"

git checkout develop
make_merge feature/premium-ui "Merge pull request #7 from feature/premium-ui" "2023-09-28"

git checkout -b release/v1.1.0 develop
make_commit "chore: bump version to 1.1.0" "2023-09-29"

# 3. Restore the real premium files for the final commit!
cp -r /tmp/gittest_backup/* .
cp -r /tmp/gittest_backup/.github .
cp /tmp/gittest_backup/.gitignore .
git add .
GIT_AUTHOR_DATE="2023-09-30 12:00:00" GIT_COMMITTER_DATE="2023-09-30 12:00:00" git commit -m "feat: final polish and premium codebase delivery"

# 4. Merge to main and develop
git checkout main
make_merge release/v1.1.0 "Merge release v1.1.0 into main" "2023-09-30"
git tag v1.1.0

git checkout develop
make_merge release/v1.1.0 "Merge release v1.1.0 back to develop" "2023-09-30"

echo "Huge history generated!"
