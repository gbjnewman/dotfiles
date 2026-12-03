@echo off
setlocal

rem Resolve the repository root from this script's location.
for %%I in ("%~dp0..\..") do set "DOTFILES_ROOT=%%~fI"
set "WEZTERM_CONFIG=%DOTFILES_ROOT%\terminals\wezterm\.wezterm.lua"
set "WEZTERM_LINK=%USERPROFILE%\.wezterm.lua"
set "WEZTERM_TEMP=%USERPROFILE%\.wezterm.lua.dotfiles-new"

if not exist "%WEZTERM_CONFIG%" (
    echo [dotfiles] WezTerm configuration not found: "%WEZTERM_CONFIG%"
    exit /b 1
)

rem Check for a leftover temporary link before doing anything.
set "WEZTERM_TEMP_EXISTS="
for /f "delims=" %%I in ('dir /a /b "%WEZTERM_TEMP%" 2^>nul') do set "WEZTERM_TEMP_EXISTS=1"

if defined WEZTERM_TEMP_EXISTS (
    echo [dotfiles] Temporary path already exists: "%WEZTERM_TEMP%"
    echo [dotfiles] Remove or inspect it before running this script again.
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
)

rem Create the replacement first. If Windows denies symlink creation,
rem the existing configuration link remains untouched.
mklink "%WEZTERM_TEMP%" "%WEZTERM_CONFIG%"
if errorlevel 1 (
    echo [dotfiles] Could not create a symbolic link.
    echo [dotfiles] Run this script from an elevated terminal or enable Windows Developer Mode.
    exit /b 1
)

rem Remove only the existing link/file entry, never its symlink target.
if defined WEZTERM_LINK_EXISTS (
    del /F /Q "%WEZTERM_LINK%"
    set "WEZTERM_LINK_EXISTS="
    for /f "delims=" %%I in ('dir /a /b "%WEZTERM_LINK%" 2^>nul') do set "WEZTERM_LINK_EXISTS=1"

    if defined WEZTERM_LINK_EXISTS (
        echo [dotfiles] Could not remove the existing entry.
        del /F /Q "%WEZTERM_TEMP%"
        exit /b 1
    )
)

rem Rename the new symlink into place on the same volume.
pushd "%USERPROFILE%"
ren ".wezterm.lua.dotfiles-new" ".wezterm.lua"
set "WEZTERM_RENAME_RESULT=%ERRORLEVEL%"
popd

if not "%WEZTERM_RENAME_RESULT%"=="0" (
    echo [dotfiles] Could not move the new symlink into place.
    echo [dotfiles] The new link remains at "%WEZTERM_TEMP%".
    exit /b 1
)

echo [dotfiles] WezTerm symlink created successfully.
