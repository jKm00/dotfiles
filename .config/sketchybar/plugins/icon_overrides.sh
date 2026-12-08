#!/usr/bin/env bash
# Per-app icon overrides for apps the vendored sketchybar-app-font has no glyph
# for (they'd otherwise fall back to the generic terminal icon). Kept separate
# from icon_map.sh so that file can be re-vendored as-is.
#
# __app_icon <AppName>  sets icon_result + icon_font. Machine-specific overrides
# live in the git-ignored icon_overrides.local.sh, which may define
# __app_icon_local <AppName>: set icon_result/icon_font and return 0 to claim
# the app. Everything else goes through __icon_map with the app font.
# Requires icon_map.sh to be sourced first.

APP_ICON_FONT="sketchybar-app-font:Regular:16.0"
NERD_ICON_FONT="Hack Nerd Font:Bold:15.0"

LOCAL_ICON_OVERRIDES="$HOME/.config/sketchybar/plugins/icon_overrides.local.sh"
[ -f "$LOCAL_ICON_OVERRIDES" ] && source "$LOCAL_ICON_OVERRIDES"

function __app_icon() {
  if declare -F __app_icon_local >/dev/null && __app_icon_local "$1"; then
    return
  fi
  case "$1" in
    "qemu-system-"*)  # Android emulator runs as a bare qemu process
      icon_result=":android:"; icon_font="$APP_ICON_FONT"; return ;;
  esac
  __icon_map "$1"; icon_font="$APP_ICON_FONT"
}
