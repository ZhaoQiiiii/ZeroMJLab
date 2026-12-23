#!/usr/bin/env bash
# Launch RL training: scripts/train.sh [TASK] [train.py args...]
# TASK defaults to Unitree-G1-Flat; all remaining args are forwarded to runtime/train.py.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

PYTHON=".venv/bin/python"
if [ ! -x "$PYTHON" ]; then
  PYTHON="python3"
fi

TASK="${1:-Unitree-G1-Flat}"
if [ $# -gt 0 ]; then
  shift
fi

exec "$PYTHON" runtime/train.py "$TASK" "$@"
