@echo off
setlocal

rem Resolve the repository root from this script's location.
for %%I in ("%~dp0..\..") do set "DOTFILES_ROOT=%%~fI"
set "WEZTERM_CONFIG=%DOTFILES_ROOT%\terminals\wezterm\.wezterm.lua"

if not exist "%WEZTERM_CONFIG%" (
    echo [dotfiles] WezTerm configuration not found: "%WEZTERM_CONFIG%"
    exit /b 1
)

if exist "%USERPROFILE%\.wezterm.lua" (
    echo [dotfiles] "%USERPROFILE%\.wezterm.lua" already exists.
    echo [dotfiles] Back it up or remove it before creating the symlink.
    exit /b 1
)

mklink "%USERPROFILE%\.wezterm.lua" "%WEZTERM_CONFIG%"
