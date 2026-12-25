#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${OUT_DIR:-$ROOT/out}"
BUSYBOX="${BUSYBOX:-}"

if [[ -z "$BUSYBOX" || ! -x "$BUSYBOX" ]]; then
  echo "Set BUSYBOX to the path of a statically linked BusyBox executable." >&2
  exit 2
fi

rm -rf "$OUT/initramfs"
mkdir -p "$OUT/initramfs"/{bin,sbin,etc/init.d,dev,proc,sys,run,tmp}
cp "$BUSYBOX" "$OUT/initramfs/bin/busybox"
chmod 0755 "$OUT/initramfs/bin/busybox"

# BusyBox applet links keep the initramfs small.
for applet in sh mount mkdir umount ls cat dmesg sleep; do
  ln -sf busybox "$OUT/initramfs/bin/$applet"
done
ln -sf ../bin/busybox "$OUT/initramfs/sbin/init"

cp -a "$ROOT/system/initramfs/." "$OUT/initramfs/"
chmod 0755 "$OUT/initramfs/init" "$OUT/initramfs/etc/init.d/rcS"

(
  cd "$OUT/initramfs"
  find . -print0 | sort -z | cpio --null -ov --format=newc 2>/dev/null | gzip -9
) > "$OUT/initramfs.cpio.gz"

echo "Created $OUT/initramfs.cpio.gz"
