#!/bin/sh
PORT=${PORT:-3000}
UUID=${UUID:?UUID env required}
WS_PATH=${WS_PATH:-/api/v1/sync}
cat > /tmp/config.json <<JSON
{"log":{"loglevel":"warning"},"inbounds":[{"port":$PORT,"protocol":"vless","settings":{"clients":[{"id":"$UUID"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"$WS_PATH"}}}],"outbounds":[{"protocol":"freedom"}]}
JSON
exec /usr/local/bin/app-core run -c /tmp/config.json
