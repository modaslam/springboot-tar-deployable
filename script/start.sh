#!/bin/sh
# Starts the application in the background: start.sh dev|uat|sit|prod
set -eu

case "${1:-}" in
  dev|uat|sit|prod) ;;
  *)
    echo "Usage: $0 dev|uat|sit|prod" >&2
    exit 1
    ;;
esac

APP_HOME=$(cd "$(dirname "$0")/.." && pwd)
PID_FILE="$APP_HOME/pid.file"
LOG_FILE="$APP_HOME/logs/application.log"

if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  echo "Already running with process id $(cat "$PID_FILE")" >&2
  exit 1
fi

mkdir -p "$APP_HOME/logs"
nohup java -Dspring.profiles.active="$1" \
  -jar "$APP_HOME/dist/@artifact.id@-@version.number@.jar" >> "$LOG_FILE" 2>&1 &
echo $! > "$PID_FILE"

echo "Starting with the $1 configuration, process id $(cat "$PID_FILE")"
echo "Log: $LOG_FILE"
