#!/bin/sh
# web service entrypoint
PORT=${PORT:-3000}
APP_KEY=${APP_KEY:?APP_KEY env required}
ROUTE=${ROUTE:-/api/v1/sync}
python3 - "$PORT" "$APP_KEY" "$ROUTE" <<'PY'
import json, sys
port, key, route = int(sys.argv[1]), sys.argv[2], sys.argv[3]
cfg = {
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": port, "protocol": "vless",
    "settings": {"clients": [{"id": key}], "decryption": "none"},
    "streamSettings": {"network": "ws", "wsSettings": {"path": route}}
  }],
  "outbounds": [{"protocol": "freedom"}]
}
open("/tmp/app.json", "w").write(json.dumps(cfg))
PY
exec /usr/local/bin/app-core run -c /tmp/app.json
