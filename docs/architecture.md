# Architecture

## Design principle

Build a modern PC operating system using the useful separation of responsibilities found in Boot to Gecko:

- Linux owns the kernel, drivers, memory management, scheduling, and core device interfaces.
- A Gonk-inspired system layer owns hardware-facing services and the privileged OS APIs.
- Gecko runs web applications and provides web-platform compatibility.
- A native desktop shell owns the PC user experience.

This is **not** a port of the original Gonk stack. Only compatible ideas and components should be reused.

## Boot path

UEFI firmware → Limine → Linux kernel + initramfs → PID 1 → system services → desktop session → Gecko applications.

Limine is the only planned bootloader for this project. GRUB is not part of the new design.

## Process and privilege boundaries

The kernel and privileged system services must not be replaced by JavaScript running inside Gecko. The runtime may request capabilities through a deliberately narrow bridge; services validate permissions and perform privileged operations.

## Platform scope

The first platform is x86_64 PC hardware. Mobile support is a future possibility, not a requirement for the initial architecture. Early graphics should use EFI framebuffer/simpledrm so the first milestone does not depend on a full desktop graphics stack.

## Open architecture decisions

These will be decided with working prototypes rather than guessed in advance:
- kernel release and configuration;
- service supervisor and IPC;
- graphics stack and compositor;
- Gecko embedding strategy;
- desktop toolkit and shell process model.
