#!/usr/bin/env bash
# Flags the tmux window of an AI agent session (e.g. Claude Code) that needs
# attention, and pokes SketchyBar so the Ghostty icon shows a count badge.
#
# Usage (from agent hooks, or by hand):
#   agent-attention.sh set     # agent finished / waits for input
#   agent-attention.sh clear   # user is back in the session
#   agent-attention.sh count   # number of flagged windows (for SketchyBar)
#
# The flag is the tmux window option @agent_attention. It is cleared
# automatically when you switch to the window (see tmux.conf).

cmd="${1:-set}"

if [ "$cmd" = count ]; then
  tmux list-windows -a -F '#{@agent_attention}' 2>/dev/null | grep -c 1
  exit 0
fi

# Hooks pass JSON on stdin; we don't need it.
[ -t 0 ] || cat >/dev/null

[ -n "$TMUX_PANE" ] || exit 0

case "$cmd" in
  set)
    # Don't flag the window you're already looking at.
    active="$(tmux display -p -t "$TMUX_PANE" '#{&&:#{window_active},#{session_attached}}' 2>/dev/null)"
    front="$(lsappinfo info -only name "$(lsappinfo front)" 2>/dev/null)"
    if [ "$active" = 1 ] && [[ "$front" == *'"Ghostty"'* ]]; then
      exit 0
    fi
    tmux set -w -t "$TMUX_PANE" @agent_attention 1
    ;;
  clear)
    [ -n "$(tmux show -wv -t "$TMUX_PANE" @agent_attention 2>/dev/null)" ] || exit 0
    tmux set -wu -t "$TMUX_PANE" @agent_attention
    ;;
  *) exit 1 ;;
esac

sketchybar --trigger agent_attention >/dev/null 2>&1
exit 0
