#!/usr/bin/env bash
# Install the packages I usually use on top of a fresh Omarchy install.
#
# Run it from a terminal (it asks for your sudo password):
#   ./installpackages.sh
#
# It only installs what's missing and does not upgrade the system; run
# `omarchy update` for that, since it snapshots the system first and runs
# Omarchy's migrations.

set -euo pipefail

cd "$(dirname "$0")"

if ! command -v omarchy &>/dev/null; then
  echo "!! This script expects Omarchy (the omarchy command wasn't found)" >&2
  exit 1
fi

read_list() {
  # One package per line; blank lines and # comments are ignored.
  grep -v -E '^\s*(#|$)' "$1"
}

if [[ -f pkglist-pacman.txt ]]; then
  echo "==> Installing repo packages"
  mapfile -t pkgs < <(read_list pkglist-pacman.txt)
  (( ${#pkgs[@]} )) && omarchy pkg add "${pkgs[@]}"
else
  echo "!! pkglist-pacman.txt not found"
fi

if [[ -f pkglist-aur.txt ]]; then
  echo "==> Installing AUR packages"
  mapfile -t pkgs < <(read_list pkglist-aur.txt)
  if (( ${#pkgs[@]} )); then
    if omarchy pkg aur accessible; then
      omarchy pkg aur add "${pkgs[@]}"
    else
      echo "!! The AUR is unreachable right now; skipped: ${pkgs[*]}"
    fi
  fi
else
  echo "!! pkglist-aur.txt not found"
fi

echo "==> All done! Run 'omarchy update' to bring the whole system up to date."
