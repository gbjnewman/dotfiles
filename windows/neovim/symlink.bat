@echo off
setlocal

rem Resolve the repository root from this script's location.
for %%I in ("%~dp0..\..") do set "DOTFILES_ROOT=%%~fI"
set "NVIM_CONFIG=%DOTFILES_ROOT%\editors\neovim\.config\nvim"

if not exist "%NVIM_CONFIG%\init.vim" (
    echo [dotfiles] Neovim configuration not found: "%NVIM_CONFIG%"
    exit /b 1
)

if exist "%LOCALAPPDATA%\nvim" (
    echo [dotfiles] "%LOCALAPPDATA%\nvim" already exists.
    echo [dotfiles] Back it up or remove it before creating the symlink.
    exit /b 1
)

mklink /D "%LOCALAPPDATA%\nvim" "%NVIM_CONFIG%"
