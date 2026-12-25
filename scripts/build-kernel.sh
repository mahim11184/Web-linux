#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${OUT_DIR:-$ROOT/out}"
KERNEL_VERSION="${KERNEL_VERSION:-6.18.71}"
JOBS="${JOBS:-2}"
SRC="$OUT/src/linux-$KERNEL_VERSION"

mkdir -p "$OUT/src" "$OUT/kernel"
if [[ ! -d "$SRC" ]]; then
  ARCHIVE="$OUT/src/linux-$KERNEL_VERSION.tar.xz"
  curl --fail --location --retry 3 "https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-$KERNEL_VERSION.tar.xz" -o "$ARCHIVE"
  tar -xJf "$ARCHIVE" -C "$OUT/src"
fi

cd "$SRC"
make ARCH=x86_64 x86_64_defconfig
scripts/config --enable CONFIG_BLK_DEV_INITRD
scripts/config --enable CONFIG_RD_GZIP
scripts/config --enable CONFIG_DEVTMPFS
scripts/config --enable CONFIG_DEVTMPFS_MOUNT
scripts/config --enable CONFIG_SERIAL_8250
scripts/config --enable CONFIG_SERIAL_8250_CONSOLE
scripts/config --enable CONFIG_VIRTIO
scripts/config --enable CONFIG_VIRTIO_PCI
scripts/config --enable CONFIG_VIRTIO_BLK
scripts/config --enable CONFIG_VIRTIO_NET
scripts/config --enable CONFIG_EXT4_FS
scripts/config --enable CONFIG_TMPFS
make ARCH=x86_64 olddefconfig
make ARCH=x86_64 -j"$JOBS" bzImage
install -D -m 0644 arch/x86/boot/bzImage "$OUT/kernel/vmlinuz"
printf '%s\n' "$KERNEL_VERSION" > "$OUT/kernel/version"
echo "Built Linux $KERNEL_VERSION: $OUT/kernel/vmlinuz"
