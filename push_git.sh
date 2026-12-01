#!/bin/bash

echo "🔄 AUTOMATING GIT WORKFLOW (Python)..."
echo "-----------------------------------"

# 1. Verify Remote
REMOTE_URL=$(git remote get-url origin)
echo "Target Repository: $REMOTE_URL"

# 2. Stage All Changes
echo " Staging all changes..."
git add .

# Check if there are actually any changes to commit
if git diff --staged --quiet; then
    echo "⚠️  No changes detected to commit."
    echo "✅ Nothing to push. Local and Remote are identical."
    echo ""
    read -n 1 -s -r -p "Press any key to close terminal..."
    echo ""
    exit 0
fi

# 3. Auto-Commit
TIMESTAMP=$(date "+%Y-%m-%d %H:%M")
COMMIT_MSG="Auto-commit: Python update at $TIMESTAMP"
echo " Committing: $COMMIT_MSG"
git commit -m "$COMMIT_MSG"

# 4. Push with Verbose Details
echo "🚀 Pushing to GitHub..."
git push -v origin main

EXIT_CODE=$?

echo "-----------------------------------"

if [ $EXIT_CODE -ne 0 ]; then
    echo "❌ Push failed. Check errors above."
else
    echo "✅ Successfully staged, committed, and pushed!"
fi

echo ""
read -n 1 -s -r -p "Press any key to close terminal..."
echo ""
exit 0
