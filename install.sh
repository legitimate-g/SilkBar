#!/usr/bin/env bash
set -Eeuo pipefail

UUID="SilkBar@legit"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
DEST="${HOME}/.local/share/cinnamon/applets/${UUID}"

fail() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

trap 'status=$?; printf "\nInstallation failed (exit status %s).\n" "$status" >&2; exit "$status"' ERR

required_files=(
    applet.js
    metadata.json
    settings-schema.json
    stylesheet.css
    icon.png
    icon.svg
)

for file in "${required_files[@]}"; do
    [[ -f "${SCRIPT_DIR}/${file}" ]] || fail "Required file '${file}' was not found. Run this script from the SilkBar repository root."
done

printf 'Installing %s...\n' "$UUID"
mkdir -p -- "$DEST"

for file in "${required_files[@]}"; do
    cp -a -- "${SCRIPT_DIR}/${file}" "$DEST/"
done

# Keep useful project documentation and license alongside the installed applet.
for file in README.md LICENSE; do
    if [[ -f "${SCRIPT_DIR}/${file}" ]]; then
        cp -a -- "${SCRIPT_DIR}/${file}" "$DEST/"
    fi
done

printf '\nSilkBar installed to:\n  %s\n' "$DEST"
printf '\nOpen System Settings > Applets and add SilkBar to a panel.\n'
printf 'For the intended layout, place it in the far-left panel zone.\n'
printf 'If it does not appear immediately, log out and back in, then check again.\n'
