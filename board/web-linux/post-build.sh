#!/bin/sh
set -eu

TARGET_DIR="${1:?Buildroot must pass TARGET_DIR}"

mkdir -p \
  "$TARGET_DIR/home/web/.mozilla-profile" \
  "$TARGET_DIR/home/web/.cache" \
  "$TARGET_DIR/run/dbus" \
  "$TARGET_DIR/var/log" \
  "$TARGET_DIR/tmp/.X11-unix"

chmod 0700 "$TARGET_DIR/home/web" "$TARGET_DIR/home/web/.mozilla-profile" "$TARGET_DIR/home/web/.cache"
chmod 1777 "$TARGET_DIR/tmp"

# The overlay and Mozilla tarball are copied before this script runs.
# Keep startup scripts executable in the generated target filesystem.
chmod 0755 "$TARGET_DIR/etc/init.d/S99win11"
chmod 0755 "$TARGET_DIR/opt/gecko/firefox"

# This is a fixed live image, so build-time documentation and development
# reference files are not useful at runtime. Keep runtime data and locales.
for dir in \
    "$TARGET_DIR/usr/share/doc" \
    "$TARGET_DIR/usr/share/man" \
    "$TARGET_DIR/usr/share/info" \
    "$TARGET_DIR/usr/share/gtk-doc"; do
    if [ -d "$dir" ]; then
        find "$dir" -mindepth 1 -delete
    fi
done

# Firefox's crash-reporting helpers are optional. Removing them saves a little
# space without removing the browser, Gecko engine, extensions, or profile.
# Keep the updater and all browser libraries/data intact.
for helper in crashreporter minidump-analyzer pingsender; do
    if [ -f "$TARGET_DIR/opt/gecko/$helper" ]; then
        rm -f "$TARGET_DIR/opt/gecko/$helper"
    fi
done

# Firefox is started as the unprivileged "web" account created by users.txt.
