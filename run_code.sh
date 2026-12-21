#!/bin/bash
FILE=$1

echo "🐍 Running Python script..."
echo "-----------------------------------"

# Activate virtual environment and run the file
source .venv/bin/activate
python "$FILE"
RUN_EXIT=$?
deactivate

echo "-----------------------------------"

if [ $RUN_EXIT -eq 0 ]; then
    echo "✅ Execution finished successfully."
else
    echo "❌ Execution failed with code $RUN_EXIT."
fi

echo ""
read -n 1 -s -r -p "Press any key to close terminal..."
echo ""
exit 0
