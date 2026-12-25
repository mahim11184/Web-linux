SHELL := /usr/bin/env bash

.PHONY: help check initramfs clean

help:
	@printf '%s\n' 'Targets:' '  check      Validate shell scripts' '  initramfs  Build initramfs (requires BUSYBOX=/path/to/static/busybox)' '  clean      Remove generated output'

check:
	@bash -n scripts/make-initramfs.sh
	@sh -n system/initramfs/init
	@sh -n system/initramfs/etc/init.d/rcS
	@echo "Source checks passed."

initramfs: check
	@BUSYBOX="$(BUSYBOX)" ./scripts/make-initramfs.sh

clean:
	rm -rf out build
