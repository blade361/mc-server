#!/bin/sh
sh /usr/local/bin/gamemodes.sh
[ -n "${PLAYIT_SECRET_KEY:-}" ] && playitd --secret="$PLAYIT_SECRET_KEY" --platform-docker --socket-path /tmp/playit.sock &
exec mcpanel -data /data -addr ":${PORT:-10000}"
