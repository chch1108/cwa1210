## ADDED Requirements

### Requirement: Development Session Startup
The system SHALL provide a startup script to prepare the environment.

#### Scenario: Start Development Session
- **WHEN** developer runs `dev:start` (or `startup.sh`)
- **THEN** system pulls latest code from git
- **AND** displays content of `handover.md`
- **AND** suggests next actions based on pending tasks

### Requirement: Development Session Ending
The system SHALL provide an ending script to conclude the environment session.

#### Scenario: End Development Session
- **WHEN** developer runs `dev:ending` (or `ending.sh`)
- **THEN** system prompts to update `task.md`
- **AND** checks if current change is complete and archives it if so
- **AND** prompts user to write/update `handover.md`
- **AND** pushes code to github
