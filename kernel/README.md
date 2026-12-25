# Linux kernel

The kernel will be a maintained upstream Linux release for x86_64.

Initial configuration goals:
- x86_64 PC hardware and UEFI boot support.
- EFI framebuffer / simpledrm for early display.
- initramfs support.
- devtmpfs, procfs, sysfs, and devpts.
- common SATA, NVMe, USB, HID, and network drivers.

A pinned kernel version and reproducible configuration will be selected before the first kernel build. Do not copy an old kernel configuration blindly.
