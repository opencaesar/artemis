#!/bin/sh
# Sysmantic's MCP server for agents (.mcp.json runs it from the repository root, with any
# arguments passed on to `sysmantic mcp`). It uses the `sysmantic` command on PATH, else the
# one in ~/.local/bin (or SYSMANTIC_INSTALL_DIR), else the one the Sysmantic VS Code extension
# carries; if there is none, it installs Sysmantic from its latest release first. macOS and
# Linux; on Windows, install Sysmantic and run `sysmantic mcp` instead.
set -e
dir=${SYSMANTIC_INSTALL_DIR:-$HOME/.local/bin}
cmd=$(command -v sysmantic || true)
if [ -z "$cmd" ] && [ -x "$dir/sysmantic" ]; then cmd="$dir/sysmantic"; fi
if [ -z "$cmd" ]; then
    cmd=$(ls -d "$HOME"/.vscode*/extensions/modelware.sysmantic-*/bin/sysmantic 2>/dev/null | sort -V | tail -n 1)
fi
if [ -z "$cmd" ]; then
    # The server speaks on stdout, so the installer's messages go to stderr.
    curl -fsSL https://github.com/modelware/sysmantic/releases/latest/download/install.sh \
        | SYSMANTIC_INSTALL_DIR="$dir" sh >&2
    cmd="$dir/sysmantic"
fi
cd "$(dirname "$0")/.."
exec "$cmd" mcp "$@"
