#!/bin/bash

# startup.sh - Prepare development session

echo "🚀 Starting development session..."

# 1. Pull latest code
echo "📥 Pulling latest changes..."
git pull

# 2. Read handover document
if [ -f "handover.md" ]; then
    echo "📄 Handover Document:"
    echo "---------------------------------------------------"
    cat handover.md
    echo "---------------------------------------------------"
else
    echo "ℹ️  No handover document found."
fi

# 3. Suggest next actions
echo "🤔 Suggested Next Actions:"
if [ -f "task.md" ]; then
    echo "Pending tasks from task.md:"
    grep -m 5 "\- \[ \]" task.md
else
    # Fallback to openspec tasks if task.md not found in root (it might be in .gemini)
    echo "Checking active changes..."
    # We assume 'openspec' is in the path or we use the local one if available? 
    # The user environment seems to have openspec, based on previous interactions, 
    # but I should check if I need to use a specific path. 
    # For now, I'll rely on global command or just generic message.
    echo "Run 'openspec list' to see active changes."
fi

echo "✅ Ready to work!"
