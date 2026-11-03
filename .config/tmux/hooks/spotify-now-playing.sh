#!/bin/bash
# Print the currently playing Spotify track for the tmux status bar.
# Reads playback state from spotify_player's CLI (`get key playback`), which
# returns the standard Spotify Web API "CurrentPlaybackContext" JSON.
#
# Output examples:
#   ▶ Mr. Bambam — Ari Bajgora
#   ▌▌ Mr. Bambam — Ari Bajgora
# Prints nothing when: nothing is playing, no active device, rate-limited,
# spotify_player is missing, or the API errors.

set -uo pipefail

# Icons (override via env if desired).
PLAY_ICON="${SPOTIFY_PLAY_ICON:-▶}"
PAUSE_ICON="${SPOTIFY_PAUSE_ICON:-▌▌}"
# Max characters for the "track — artist" text before truncating with an ellipsis.
MAX_LEN="${SPOTIFY_MAX_LEN:-40}"

command -v spotify_player >/dev/null 2>&1 || exit 0
command -v jq >/dev/null 2>&1 || exit 0

# Cache the raw playback JSON briefly so frequent status-bar redraws don't hit
# the Spotify API on every refresh (avoids rate-limiting / 429s).
CACHE_TTL="${SPOTIFY_CACHE_TTL:-6}"
CACHE_FILE="${TMPDIR:-/tmp}/tmux-spotify-now-playing.$(id -u).json"

# How long (seconds) a cached track stays valid to display when fresh fetches
# keep failing (e.g. sustained rate-limiting). After this, we stop showing a
# stale song rather than freeze forever.
STALE_MAX="${SPOTIFY_STALE_MAX:-60}"

# Status-bar calls must never block. If spotify_player's token refresh fails it
# falls back to interactive OAuth: it opens a browser tab and waits forever for
# a callback on 127.0.0.1:8989. Without a timeout, every status refresh spawned
# another hung process and another tab. So: one fetch at a time, a hard
# timeout, and a long backoff after a timeout (the auth-prompt signature).
FETCH_TIMEOUT="${SPOTIFY_FETCH_TIMEOUT:-5}"
AUTH_BACKOFF="${SPOTIFY_AUTH_BACKOFF:-900}"
LOCK_DIR="${TMPDIR:-/tmp}/tmux-spotify-now-playing.$(id -u).lock"
BACKOFF_FILE="${TMPDIR:-/tmp}/tmux-spotify-now-playing.$(id -u).backoff"

file_age() {
  [ -e "$1" ] || { echo 999999; return; }
  local now mtime
  now="$(date +%s)"
  mtime="$(stat -f %m "$1" 2>/dev/null || stat -c %Y "$1" 2>/dev/null || echo 0)"
  echo $((now - mtime))
}

# Run `spotify_player get key playback`, killing it after FETCH_TIMEOUT seconds.
# Prints the output; returns 124 on timeout.
fetch_playback() {
  local out pid watcher rc
  out="$(mktemp "${TMPDIR:-/tmp}/tmux-spotify.XXXXXX")" || return 1
  spotify_player get key playback >"$out" 2>/dev/null </dev/null &
  pid=$!
  ( sleep "$FETCH_TIMEOUT"; kill "$pid" 2>/dev/null ) >/dev/null 2>&1 &
  watcher=$!
  wait "$pid"
  rc=$?
  kill "$watcher" 2>/dev/null
  cat "$out"
  rm -f "$out"
  # 143 = killed by SIGTERM from the watcher.
  [ "$rc" -eq 143 ] && return 124
  return "$rc"
}

age="$(file_age "$CACHE_FILE")"
playback=""
fresh=""

# Clear a stale lock left behind by a crashed run.
[ "$(file_age "$LOCK_DIR")" -gt $((FETCH_TIMEOUT * 3)) ] && rmdir "$LOCK_DIR" 2>/dev/null

if [ "$age" -lt "$CACHE_TTL" ]; then
  # Fresh cache: reuse it, no API call.
  playback="$(cat "$CACHE_FILE" 2>/dev/null)"
else
  # Stale/missing cache: fetch fresh, unless backing off after an auth hang or
  # another fetch is already in flight.
  if [ "$(file_age "$BACKOFF_FILE")" -ge "$AUTH_BACKOFF" ] && mkdir "$LOCK_DIR" 2>/dev/null; then
    fresh="$(fetch_playback)"
    [ $? -eq 124 ] && touch "$BACKOFF_FILE"
    rmdir "$LOCK_DIR" 2>/dev/null
  fi
  if echo "$fresh" | jq -e 'type == "object" and .item != null' >/dev/null 2>&1; then
    # Good response with a track: cache it and use it.
    printf '%s' "$fresh" > "$CACHE_FILE" 2>/dev/null
    rm -f "$BACKOFF_FILE"
    playback="$fresh"
  elif [ "$age" -lt "$STALE_MAX" ]; then
    # Fetch failed/empty/skipped (rate-limited, no device, etc.) but the last
    # known track is still recent enough: keep showing it to avoid flicker.
    playback="$(cat "$CACHE_FILE" 2>/dev/null)"
  fi
fi

# Bail out unless we ended up with a JSON object with a track item.
echo "$playback" | jq -e 'type == "object" and .item != null' >/dev/null 2>&1 || exit 0

is_playing="$(echo "$playback" | jq -r '.is_playing // false')"
track="$(echo "$playback" | jq -r '.item.name // empty')"
artists="$(echo "$playback" | jq -r '[.item.artists[]?.name] | join(", ")')"

[ -z "$track" ] && exit 0

if [ "$is_playing" = "true" ]; then
  icon="$PLAY_ICON"
else
  icon="$PAUSE_ICON"
fi

if [ -n "$artists" ]; then
  text="$track — $artists"
else
  text="$track"
fi

# Truncate long text so it doesn't blow out the status bar.
if [ "${#text}" -gt "$MAX_LEN" ]; then
  text="${text:0:$((MAX_LEN - 1))}…"
fi

printf '%s %s' "$icon" "$text"
