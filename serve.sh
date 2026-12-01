#!/usr/bin/env bash
# Preview the site locally, drafts included.
#
# Usage: ./serve.sh [extra `zola serve` flags]
#   PORT=8080 ./serve.sh    use another port (default: 4000)
set -euo pipefail
cd "$(dirname "$0")"

# Prefer the project's own zola binary, else whatever is on PATH.
ZOLA=./bin/zola
[ -x "$ZOLA" ] || ZOLA=zola

# --base-url / with --no-port-append gives host-relative links, so the preview
# works through a proxy or an SSH tunnel as well as on localhost.
exec "$ZOLA" serve \
	--drafts \
	--port "${PORT:-4000}" \
	--base-url / \
	--no-port-append \
	"$@"
