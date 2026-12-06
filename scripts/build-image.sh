#!/usr/bin/env bash
set -Eeuo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
command -v lb >/dev/null || { echo 'Install live-build first.'; exit 1; }
mkdir -p "$root/outputs"
# WSL's /tmp and home filesystem may be on a small C: drive. Set
# SKYOS_BUILD_ROOT to a folder on a larger drive such as /mnt/d/SkyOS-build.
build_root="${SKYOS_BUILD_ROOT:-$HOME}"
mkdir -p "$build_root"
build_dir="$(mktemp -d "$build_root/skyos-build.XXXXXX")"
cp -a "$root/iso/." "$build_dir/"
cd "$build_dir"
chmod +x auto/config config/hooks/live/010-skyos-branding.hook.chroot
sudo lb config
sudo lb build
image="$(find . -maxdepth 1 -type f -name '*.iso' -print -quit)"
test -n "$image"
sudo install -m 0644 "$image" "$root/outputs/SkyOS-Horizon-0.1.0-amd64.iso"
sha256sum "$root/outputs/SkyOS-Horizon-0.1.0-amd64.iso" > "$root/outputs/SkyOS-Horizon-0.1.0-amd64.iso.sha256"
