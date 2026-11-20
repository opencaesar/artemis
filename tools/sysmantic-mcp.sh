#!/bin/sh
# Sysmantic's MCP server on this repository's model, for agents (.mcp.json runs it). If the
# `sysmantic` command is not installed, it is installed first, from its latest release, into
# ~/.local/bin (or SYSMANTIC_INSTALL_DIR). macOS and Linux; on Windows, install Sysmantic and
# run `sysmantic mcp --workspace model/sysml` instead.
set -e
dir=${SYSMANTIC_INSTALL_DIR:-$HOME/.local/bin}
cmd=$(command -v sysmantic || true)
if [ -z "$cmd" ] && [ -x "$dir/sysmantic" ]; then cmd="$dir/sysmantic"; fi
if [ -z "$cmd" ]; then
    # The server speaks on stdout, so the installer's messages go to stderr.
    curl -fsSL https://github.com/modelware/sysmantic/releases/latest/download/install.sh \
        | SYSMANTIC_INSTALL_DIR="$dir" sh >&2
    cmd="$dir/sysmantic"
fi
cd "$(dirname "$0")/.."
exec "$cmd" mcp --workspace model/sysml
