# Change: Add Development Workflow Scripts

## Why
To standardize the development session lifecycle. 
- `startup.sh` ensures developers always have the latest code and context before starting.
- `ending.sh` automates the wrap-up process (updating tasks, archiving, handover, pushing) to reduce administrative overhead and context loss.

## What Changes
- [NEW] `scripts/startup.sh`: Script to pull code, read handover, suggest actions.
- [NEW] `scripts/ending.sh`: Script to update tasks, archive changes, write handover, push code.
- [NEW] `handover.md`: File to store context between sessions.

## Impact
- Affected specs: `dev-workflow`
- Affected code: New `scripts/` directory.
