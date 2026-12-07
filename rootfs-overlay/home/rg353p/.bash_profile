if [ -z "${WAYLAND_DISPLAY:-}" ] && [ "$(tty)" = "/dev/tty1" ]; then
  export XDG_RUNTIME_DIR="/run/user/$(id -u)"
  export SDL_VIDEODRIVER=wayland
  export MOZ_ENABLE_WAYLAND=1
  exec labwc
fi
