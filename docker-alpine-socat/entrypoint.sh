#!/bin/sh
set -e

if [ -z "$TARGET_HOST" ]; then
  echo "ERROR: TARGET_HOST is not set"
  exit 1
fi

if [ -z "$TARGET_PORT" ]; then
  echo "ERROR: TARGET_PORT is not set"
  exit 1
fi

if [ -z "$LISTEN_PORT" ]; then
  echo "ERROR: LISTEN_PORT is not set"
  exit 1
fi

echo "Environment OK: forwarding ${LISTEN_PORT} -> ${TARGET_HOST}:${TARGET_PORT}"

exec socat TCP-LISTEN:${LISTEN_PORT},fork,reuseaddr TCP:${TARGET_HOST}:${TARGET_PORT}