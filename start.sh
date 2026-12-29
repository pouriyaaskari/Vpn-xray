#!/bin/sh
set -e

if [ -z "$UUID" ]; then
  echo "ERROR: Please set the UUID environment variable in Railway Variables."
  exit 1
fi

PORT="${PORT:-8080}"
WS_PATH="${WS_PATH:-/ws-path}"

case "$WS_PATH" in
  /*) ;;
  *) WS_PATH="/${WS_PATH}" ;;
esac

sed -e "s|__PORT__|${PORT}|g" \
    -e "s|__UUID__|${UUID}|g" \
    -e "s|__WS_PATH__|${WS_PATH}|g" \
    /etc/xray/config.template.json > /tmp/config.json

exec /usr/local/bin/xray run -config /tmp/config.json
