#!/bin/bash
# Hermes Backup Script - Auto-syncs memory, skills, and config to GitHub

set -e

GITHUB_TOKEN=$(security find-internet-password -s github.com -w 2>/dev/null)
cd ~/hermes-backup

git remote set-url origin https://x-access-token:$GITHUB_TOKEN@github.com/charliec05/hermes-backup.git

git add -A

# Only commit if there are changes
if git diff --staged --quiet; then
    echo "No changes to backup"
else
    git commit -m "Backup: $(date '+%Y-%m-%d %H:%M')"
    git push
    echo "Backup pushed successfully"
fi
