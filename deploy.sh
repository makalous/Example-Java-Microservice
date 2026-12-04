#!/usr/bin/env bash
set -euo pipefail

CONFIG_SRC="$(dirname "$0")/application.properties"
CONFIG_DST="/opt/app/application.properties"

cp -f /opt/app/app.jar /opt/app/app.jar.prev 2>/dev/null || true
cp "$1" /opt/app/app.jar
install -m 600 "$CONFIG_SRC" "$CONFIG_DST"

sudo /usr/bin/systemctl restart app

for i in $(seq 1 30); do
  curl -ksf -o /dev/null https://localhost:9043/v3/api-docs \
    && echo "App is up" \
    && exit 0
  sleep 2
done

echo "App did not start in 60 s" >&2
exit 1