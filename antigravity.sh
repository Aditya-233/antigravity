#!/usr/bin/env bash
APP_BIN="${ANTIGRAVITY_BIN:-/opt/Antigravity/antigravity}"
unset NODE_OPTIONS
export ELECTRON_OZONE_PLATFORM_HINT="${ELECTRON_OZONE_PLATFORM_HINT:-auto}"
export LIBVA_DRIVER_NAME="${LIBVA_DRIVER_NAME:-iHD}"
export GTK_USE_PORTAL="${GTK_USE_PORTAL:-0}"

if [ "${ELECTRON_OZONE_PLATFORM_HINT}" = "headless" ]; then
  exec "$APP_BIN" "$@"
fi

XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-"$HOME/.config"}"
USR_CONF="${XDG_CONFIG_HOME}/antigravity-flags.conf"

FLAGS=(
  --ozone-platform=wayland
  --ignore-gpu-blocklist
)

if [[ -r "$USR_CONF" ]]; then
  while IFS= read -r line; do
    [[ "$line" =~ ^[[:space:]]*(#|$) ]] && continue
    FLAGS+=("$line")
  done < "$USR_CONF"
else
  FLAGS+=(
    --enable-gpu-rasterization
    --enable-zero-copy
    --disable-features=Vulkan
    --enable-features=VaapiVideoDecodeLinuxGL,VaapiIgnoreDriverChecks,WaylandWindowDecorations,WaylandPerSurfaceScale
  )
fi

exec "$APP_BIN" "${FLAGS[@]}" "$@"
