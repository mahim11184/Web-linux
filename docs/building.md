# Building Web Linux

The first image target is **x86_64 PC**. The build is intentionally performed by GitHub Actions so a local Linux workstation is not required.

## Pinned components

- Linux kernel: **6.18.71**, an upstream long-term support series.
- Limine: **12.12.0** binary release.
- Early userspace: static BusyBox plus the project init scripts.
- Image format: hybrid BIOS/UEFI bootable ISO.

Versions are pinned in `.github/workflows/build-iso.yml` so builds do not silently change when upstream releases move.

## Build

Run **Actions → Build Web Linux ISO → Run workflow** on the `fresh-start` branch. The workflow builds the kernel, creates the initramfs, packages the Limine ISO, and uploads `web-linux-x86_64.iso` as an artifact.

The first boot target is deliberately small: Linux starts PID 1, mounts devtmpfs/proc/sysfs, then opens the BusyBox rescue shell. This is a boot-chain milestone, not yet a graphical desktop or a complete Gonk replacement.

## Local prerequisites

A Linux x86_64 host needs the kernel build dependencies, `busybox-static`, `cpio`, `xorriso`, and `xz-utils`. Run:

```sh
./scripts/build-kernel.sh
make initramfs BUSYBOX=/usr/bin/busybox
# Place the Limine 12.12.0 binary release in out/limine, then:
./scripts/make-iso.sh
```

Generated files live in `out/` and are not committed.
