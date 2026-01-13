#!/bin/sh
set -e

HOST="${MONGO_HOST:-mongodb}"
PORT="${MONGO_PORT:-27017}"

echo "wait-for-mongo: waiting for $HOST:$PORT (timeout 120s)..."

for i in $(seq 1 120); do
  if nc -z "$HOST" "$PORT"; then
    echo "wait-for-mongo: tcp $HOST:$PORT reachable"
    break
  fi
  sleep 1
done

echo "wait-for-mongo: starting app with MONGO_URI=$MONGO_URI"
exec "$@"
