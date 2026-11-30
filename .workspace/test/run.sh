#!/usr/bin/env bash
set -euo pipefail
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$dir"
"${LUA:-lua}" .workspace/test/smoke.lua
"${LUA:-lua}" .workspace/test/client.lua
"${LUA:-lua}" .workspace/test/no_raw_print.lua
