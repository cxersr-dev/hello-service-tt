#!/bin/sh
set -e
: "${UUID:?UUID env required}"
: "${WSPATH:=/api}"
: "${PORT:=8080}"
export UUID WSPATH PORT
mkdir -p /usr/local/etc/node
envsubst < /usr/local/etc/node/config.template.json > /usr/local/etc/node/config.json
exec /usr/local/bin/core run -config /usr/local/etc/node/config.json
