@echo off
setlocal enabledelayedexpansion

set "ROOT=%~dp0"
set "RULES_FILE=%ROOT%destructive_matchers.rules"
set "MEMORY_DIR=%ROOT%memory"
set "SUMMARY_FILE=%MEMORY_DIR%\SUMMARY.md"

:: Ensure memory directory exists
if not exist "%MEMORY_DIR%" mkdir "%MEMORY_DIR%"
if not exist "%SUMMARY_FILE%" echo # Copilot Episode Summary > "%SUMMARY_FILE%"

:: Build the deny-tool flags from rules file
set "DENY_FLAGS="
if exist "%RULES_FILE%" (
    for /f "usebackq tokens=1,2,3 delims=|" %%a in ("%RULES_FILE%") do (
        set "line=%%a"
        if "!line:~0,1!" neq "#" (
            if "%%a"=="deny" (
                set "DENY_FLAGS=!DENY_FLAGS! --deny-tool="shell(%%c)""
            )
            if "%%a"=="confirm" (
                if "%COPILOT_ALLOW_DESTRUCTIVE%" neq "1" (
                    set "DENY_FLAGS=!DENY_FLAGS! --deny-tool="shell(%%c)""
                )
            )
        )
    )
)

:: System Instruction for Episodic Memory
set "SYSTEM_MSG=Before starting, read %SUMMARY_FILE% to understand the current state and previous actions."

:: Launch Copilot with high autonomy and guard rules
gh copilot -i "%SYSTEM_MSG% %*" --yolo !DENY_FLAGS!
