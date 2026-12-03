@echo off

rem Resolve the repository root from this script's location.
for %%I in ("%~dp0..\..") do set "DOTFILES_ROOT=%%~fI"

if not exist "%DOTFILES_ROOT%\README.md" (
    echo [dotfiles] Could not find the repository root: "%DOTFILES_ROOT%"
    exit /b 1
)

rem Load aliases. Missing files should not prevent CMD from starting.
if exist "%DOTFILES_ROOT%\windows\cmd\alias.bat" (
    call "%DOTFILES_ROOT%\windows\cmd\alias.bat"
) else (
    echo [dotfiles] Alias setup not found: "%DOTFILES_ROOT%\windows\cmd\alias.bat"
)
