# Web Linux

A fresh PC operating-system project inspired by the architecture of Boot to Gecko.

**Target:** x86_64 PCs first  
**Boot:** Limine  
**Kernel:** Linux  
**System architecture:** a modern, Gonk-inspired hardware and service layer  
**Application runtime:** Gecko (integration planned; not bundled yet)

This repository is a clean restart. The previous Web Linux implementation is not part of this branch's design.

## Current stage

The first milestone is a minimal, auditable boot foundation:

1. Boot an x86_64 machine through Limine.
2. Load a Linux kernel and a small initramfs.
3. Start a minimal userspace and expose the basic Linux device interfaces.
4. Add the hardware abstraction and system services as separate components.
5. Integrate a modern Gecko runtime and build the desktop shell.

No old Buildroot, GRUB, Xorg kiosk, or Firefox ESR setup is reused.

## Repository layout

- `boot/limine/` — Limine configuration.
- `kernel/` — kernel configuration and integration notes.
- `system/initramfs/` — initial userspace files.
- `system/hal/` — planned hardware abstraction layer.
- `system/services/` — planned system services.
- `runtime/gecko/` — Gecko integration boundary.
- `desktop/` — original PC shell, designed separately from the browser runtime.
- `scripts/` — reproducible local build helpers.
- `docs/` — architecture and milestone notes.

## Build status

This is an architecture and boot-scaffold repository, not a bootable ISO yet. A kernel source/build pipeline and Limine ISO packaging will be added as separately testable milestones.

See [docs/architecture.md](docs/architecture.md) and [docs/roadmap.md](docs/roadmap.md).
