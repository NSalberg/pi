#!/usr/bin/env bash
set -euo pipefail

if [ "${PI_CODING_AGENT_DIR:-}" = "" ]; then
  PI_CODING_AGENT_DIR="$HOME/.pi"
fi

project_settings_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.pi"

mkdir -p "$PI_CODING_AGENT_DIR"
rsync -a --delete "$project_settings_dir/" "$PI_CODING_AGENT_DIR/"

npm --prefix "$PI_CODING_AGENT_DIR/npm" ci
