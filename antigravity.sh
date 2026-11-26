#!/bin/sh
APP_BIN="${ANTIGRAVITY_BIN:-/opt/Antigravity/antigravity}"
unset NODE_OPTIONS
export ELECTRON_OZONE_PLATFORM_HINT="${ELECTRON_OZONE_PLATFORM_HINT:-auto}"
export LIBVA_DRIVER_NAME="${LIBVA_DRIVER_NAME:-iHD}"
export GTK_USE_PORTAL="${GTK_USE_PORTAL:-0}"

if [ "${ELECTRON_OZONE_PLATFORM_HINT}" = "headless" ]; then
  exec "$APP_BIN" "$@"
fi

exec "$APP_BIN" \
  --ozone-platform=wayland \
  --enable-gpu-rasterization \
  --enable-zero-copy \
  --ignore-gpu-blocklist \
  --disable-features=Vulkan \
  --enable-features=VaapiVideoDecodeLinuxGL,VaapiIgnoreDriverChecks,WaylandWindowDecorations,WaylandPerSurfaceScale \
  "$@"
