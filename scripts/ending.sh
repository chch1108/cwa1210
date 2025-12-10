#!/bin/bash

# ending.sh - Wrap up development session

echo "🎬 Wrapping up development session..."

# 1. Update tasks
echo "📝 Don't forget to update your tasks!"
if [ -f "task.md" ]; then
    echo "Opening task.md..."
    # 'open' is macOS specific, use with care or check OS. User is on mac.
    open task.md 2>/dev/null || echo "Could not open task.md automatically."
fi
read -p "Press Enter when you have updated your tasks..."

# 2. Check and Archive Changes
echo "📦 Checking active changes..."
if command -v openspec &> /dev/null; then
    openspec list
    read -p "Do you want to archive any changes? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        read -p "Enter change-id to archive: " CHANGE_ID
        openspec archive "$CHANGE_ID"
    fi
else
    echo "openspec command not found. Skipping archive check."
fi

# 3. Write Handover
echo "✍️  Update handover.md for the next session."
if [ ! -f "handover.md" ]; then
    touch handover.md
fi
open handover.md 2>/dev/null || echo "Could not open handover.md automatically. Please edit it manually."
read -p "Press Enter when you have finished writing handover notes..."

# 4. Push Code
echo "📤 Pushing code to remote..."
read -p "Commit message: " COMMIT_MSG
if [ -n "$COMMIT_MSG" ]; then
    git add .
    git commit -m "$COMMIT_MSG"
    git push
else
    echo "No commit message provided. Skipping push."
fi

echo "👋 Session finished. Bye!"
