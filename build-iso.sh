#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
if [ "$(id -u)" -ne 0 ]; then
  echo "Ejecuta: sudo bash scripts/build-iso.sh"
  exit 1
fi
. /etc/os-release
case "${ID:-}" in
  debian|ubuntu) ;;
  *) echo "Usa Debian o Ubuntu como sistema constructor."; exit 1 ;;
esac
apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso isolinux syslinux-common
mkdir -p output
lb clean --purge || true
lb config \
  --distribution stable \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --bootappend-live "boot=live components quiet splash" \
  --debian-installer none \
  --archive-areas "main contrib non-free-firmware" \
  --iso-application "NexOS Alpha" \
  --iso-volume "NEXOS_ALPHA"
mkdir -p config/package-lists config/hooks/live
cp "$ROOT/config/package-lists/nexos.list.chroot" config/package-lists/
cp "$ROOT/config/hooks/live/"*.hook.chroot config/hooks/live/
chmod +x config/hooks/live/*.hook.chroot
mkdir -p config/includes.chroot/opt/nexos
cp -r "$ROOT/nexos-ui/"* config/includes.chroot/opt/nexos/
lb build
mkdir -p output
find . -maxdepth 1 -type f -name '*.iso' -exec cp {} output/NexOS-Alpha-amd64.iso \;
echo "ISO lista: $ROOT/output/NexOS-Alpha-amd64.iso"
