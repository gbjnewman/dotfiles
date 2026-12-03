#!/usr/bin/env bash

set -Eeuo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
: "${HOME:?HOME must be set}"

if ! command -v stow >/dev/null 2>&1; then
    printf 'GNU Stow is required but was not found in PATH.\n' >&2
    exit 1
fi

stow_dirs=(
    "$DOTFILES_DIR/editors"
    "$DOTFILES_DIR/editors"
    "$DOTFILES_DIR"
    "$DOTFILES_DIR/multiplexers"
    "$DOTFILES_DIR/rss"
    "$DOTFILES_DIR/shells"
    "$DOTFILES_DIR/system"
    "$DOTFILES_DIR/system"
    "$DOTFILES_DIR/terminals"
    "$DOTFILES_DIR/terminals"
    "$DOTFILES_DIR"
)

stow_targets=(
    "$HOME/.vim"
    "$HOME/.config/nvim"
    "$HOME/.config/fastfetch"
    "$HOME"
    "$HOME/.newsboat"
    "$HOME"
    "$HOME/.config/systemd/user"
    "$HOME"
    "$HOME/.config/alacritty"
    "$HOME"
    "$HOME/bin"
)

stow_packages=(
    vim
    nvim
    fastfetch
    tmux
    newsboat
    bash
    systemd
    x11
    alacritty
    wezterm
    bin
)

if (( ${#stow_dirs[@]} != ${#stow_targets[@]} || ${#stow_dirs[@]} != ${#stow_packages[@]} )); then
    printf 'Internal error: Stow package mapping arrays have different lengths.\n' >&2
    exit 1
fi

for i in "${!stow_packages[@]}"; do
    package_dir="${stow_dirs[$i]}/${stow_packages[$i]}"
    if [[ ! -d "$package_dir" ]]; then
        printf 'Required Stow package is missing: %s\n' "$package_dir" >&2
        exit 1
    fi
done

printf 'Checking all Stow packages for conflicts...\n'

for i in "${!stow_packages[@]}"; do
    stow \
        --simulate \
        --verbose \
        --dir="${stow_dirs[$i]}" \
        --target="${stow_targets[$i]}" \
        "${stow_packages[$i]}"
done

printf '\nInstalling dotfiles...\n'

for i in "${!stow_packages[@]}"; do
    stow \
        --dir="${stow_dirs[$i]}" \
        --target="${stow_targets[$i]}" \
        "${stow_packages[$i]}"
done

printf '\nDotfiles linked successfully.\n'
