# Episodic Memory for Copilot

The "Episodic Memory" system provides a high-level record of all actions performed by the GitHub Copilot CLI within the `copilot-high-auto` environment.

## Memory Architecture

All memory-related data is stored in the `memory/` directory:

| File | Purpose |
| :--- | :--- |
| `SUMMARY.md` | High-level summary of major milestones and batch operations. |

## Contextual Awareness (The Summary)

To prevent context bloat, the system maintains a `SUMMARY.md` file:
- **System Instruction**: The `copilot-high-auto.cmd` launcher prepends a directive: *"Before starting, read memory/SUMMARY.md to understand the current state and previous actions."*

This allows Copilot to "remember" what it did in previous sessions without re-reading thousands of lines of raw logs.

## Maintenance

- **Persistence**: The memory remains across sessions, allowing for long-running autonomous tasks.
