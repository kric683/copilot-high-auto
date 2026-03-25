# copilot-high-auto

> [!CAUTION]
> **READ THE [DISCLAIMER.md](DISCLAIMER.md) BEFORE USE.** High-autonomy operations carry significant risk of data loss. By using this tool, you assume all responsibility for any damage caused.

A Windows-native high-autonomy GitHub Copilot CLI launcher with automated guard rules and episodic memory.

## Architecture

- **`copilot-high-auto.cmd`**: Launcher batch file that translates `destructive_matchers.rules` into `--deny-tool` flags for `gh copilot`.
- **`destructive_matchers.rules`**: Regex patterns for dangerous commands to be blocked by the CLI.
- **Episodic Memory**: Maintains a `memory/SUMMARY.md` to provide the AI with context from previous sessions.

## Usage

1. Add this folder to your system `PATH`.
2. Run `copilot-high-auto` with your request:
   ```cmd
   copilot-high-auto "Optimize the database schema"
   ```

## Safety

This tool uses the `--yolo` flag for Copilot but layers on local safety rules. Commands matching patterns in `destructive_matchers.rules` will be denied by the Copilot engine itself via the `--deny-tool` flag.
