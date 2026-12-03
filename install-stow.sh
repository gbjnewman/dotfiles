#!/usr/bin/env bash

set -Eeuo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
: "${HOME:?HOME must be set}"

if ! command -v stow >/dev/null 2>&1; then
    printf 'GNU Stow is required but was not found in PATH.\n' >&2
    exit 1
fi

packages=(
    editors
    fastfetch
    multiplexers
    rss
    shells
    system
    terminals
)

for package in "${packages[@]}" bin; do
    if [[ ! -d "$DOTFILES_DIR/$package" ]]; then
        printf 'Required package directory is missing: %s\n' "$DOTFILES_DIR/$package" >&2
        exit 1
    fi
done

mkdir -p "$HOME/bin"

printf 'Checking for Stow conflicts...\n'

# Preflight both targets before changing either one.
stow --simulate --verbose --dir="$DOTFILES_DIR" --target="$HOME" "${packages[@]}"
stow --simulate --verbose --dir="$DOTFILES_DIR" --target="$HOME/bin" bin

printf '\nInstalling dotfiles...\n'

stow --dir="$DOTFILES_DIR" --target="$HOME" "${packages[@]}"
stow --dir="$DOTFILES_DIR" --target="$HOME/bin" bin

printf '\nDotfiles linked successfully.\n'
