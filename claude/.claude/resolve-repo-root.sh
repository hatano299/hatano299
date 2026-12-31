#!/bin/bash
set -euo pipefail

resolved="$(readlink -f "$1")"
if [ -d "$resolved" ]; then
	dir="$resolved"
else
	dir="$(dirname "$resolved")"
fi

git -C "$dir" rev-parse --show-toplevel
