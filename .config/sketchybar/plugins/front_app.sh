#!/usr/bin/env bash

source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/plugins/icon_map.sh"
source "$HOME/.config/sketchybar/plugins/icon_overrides.sh"

if [ "$SENDER" = "front_app_switched" ]; then
  __app_icon "$INFO"
  sketchybar --set "$NAME" \
    icon="$icon_result" \
    icon.font="$icon_font" \
    icon.color="$CORAL" \
    label="$INFO" \
    label.color="$FG_STRONG"
fi
