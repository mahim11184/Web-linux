# Roadmap

## M0 — Repository and boot contract
- [x] Establish a clean architecture and repository layout.
- [x] Define Limine's Linux kernel + initramfs boot entry.
- [x] Add a minimal initramfs PID 1.
- [ ] Pin and build a maintained Linux kernel.
- [ ] Package a bootable UEFI ISO with Limine.
- [ ] Test in QEMU before physical hardware.

## M1 — First boot
- [ ] Reach the initramfs rescue shell on x86_64.
- [ ] Verify console, storage, USB keyboard, and network drivers.
- [ ] Add structured startup logging.

## M2 — Modern system layer
- [ ] Implement device discovery and HAL interfaces.
- [ ] Select IPC and service supervision.
- [ ] Add session, input, display, audio, power, and network services.

## M3 — Gecko
- [ ] Select a maintained Gecko source release.
- [ ] Build and launch Gecko on the target graphics stack.
- [ ] Implement a permission-checked system capability bridge.

## M4 — PC desktop
- [ ] Build an original desktop shell.
- [ ] Add application lifecycle and system settings.
- [ ] Integrate Gecko applications without making the shell itself the OS.

## M5 — Distribution
- [ ] Reproducible ISO build.
- [ ] QEMU test workflow and artifact publishing.
- [ ] Hardware compatibility documentation.
