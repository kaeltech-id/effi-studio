#!/bin/bash

PIDFILE="$HOME/.efficlaude/worker.pid"
LOGFILE="$HOME/.efficlaude/worker.log"
WORKER="$HOME/.efficlaude/server/worker.py"
# The worker's dependencies live in its venv; fall back to python3 only when it is absent.
PYTHON="$HOME/.efficlaude/venv/bin/python"
[ -x "$PYTHON" ] || PYTHON="python3"

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  echo "EffiClaude worker already running (PID $(cat "$PIDFILE"))"
  exit 0
fi

nohup "$PYTHON" "$WORKER" >> "$LOGFILE" 2>&1 &
echo $! > "$PIDFILE"
echo "EffiClaude worker started (PID $!)"
