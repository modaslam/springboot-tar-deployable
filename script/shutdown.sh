#!/bin/sh
# Stops the application and waits for it to finish its open requests
set -eu

APP_HOME=$(cd "$(dirname "$0")/.." && pwd)
PID_FILE="$APP_HOME/pid.file"

if [ ! -f "$PID_FILE" ]; then
  echo "Not running: there is no $PID_FILE" >&2
  exit 1
fi

PID=$(cat "$PID_FILE")
if ! kill "$PID" 2>/dev/null; then
  echo "Process $PID was not running"
  rm -f "$PID_FILE"
  exit 0
fi

seconds=0
while kill -0 "$PID" 2>/dev/null; do
  if [ "$seconds" -ge 40 ]; then
    echo "Process $PID is still running after 40 seconds" >&2
    exit 1
  fi
  sleep 1
  seconds=$((seconds + 1))
done

rm -f "$PID_FILE"
echo "Stopped"
