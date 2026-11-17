#!/usr/bin/env bash
# Launch the instrumented RelWithDebInfo WSJT-X build (TXDIAG logs).
# Uses the normal settings file: ~/.config/WSJT-X.ini
# TXDIAG lines go to: ~/.local/share/WSJT-X/wsjtx_syslog.log
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD="${ROOT}/wsjtx-build"
BIN="${BUILD}/wsjtx"
if [[ ! -x "$BIN" ]]; then
  echo "wsjtx binary not found: $BIN" >&2
  echo "Build it first from ${ROOT} (cmake + make in wsjtx-build)." >&2
  exit 1
fi
export PATH="${BUILD}${PATH:+:${PATH}}"
# Hamlib is statically linked from /home/jeff/hamlib-prefix; keep the prefix
# on the path in case a plugin or helper still looks for it.
if [[ -d /home/jeff/hamlib-prefix/lib ]]; then
  export LD_LIBRARY_PATH="/home/jeff/hamlib-prefix/lib${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
fi
exec "$BIN" "$@"
