@echo off
setlocal

rem Resolve the repository root from this script's location.
for %%I in ("%~dp0..\..") do set "DOTFILES_ROOT=%%~fI"
set "WEZTERM_CONFIG=%DOTFILES_ROOT%\terminals\wezterm\.wezterm.lua"
set "WEZTERM_LINK=%USERPROFILE%\.wezterm.lua"

if not exist "%WEZTERM_CONFIG%" (
    echo [dotfiles] WezTerm configuration not found: "%WEZTERM_CONFIG%"
    exit /b 1
)

rem Check for an existing file or symlink, including a dangling symlink.
set "WEZTERM_LINK_EXISTS="
for /f "delims=" %%I in ('dir /a /b "%WEZTERM_LINK%" 2^>nul') do set "WEZTERM_LINK_EXISTS=1"

if defined WEZTERM_LINK_EXISTS (
    echo [dotfiles] "%WEZTERM_LINK%" already exists.
    choice /C YN /N /M "[dotfiles] Replace it with the dotfiles symlink? [Y/N] "
    if errorlevel 2 (
        echo [dotfiles] No changes made.
        exit /b 0
    )

    rem Delete the link/file at this path only. For a symlink, its target is untouched.
    del /F /Q "%WEZTERM_LINK%"
    if exist "%WEZTERM_LINK%" (
        echo [dotfiles] Could not remove "%WEZTERM_LINK%".
        exit /b 1
    )
)

mklink "%WEZTERM_LINK%" "%WEZTERM_CONFIG%"
if errorlevel 1 (
    echo [dotfiles] Failed to create the WezTerm symlink.
    exit /b 1
)

echo [dotfiles] WezTerm symlink created successfully.
