#!/bin/bash
set -euo pipefail

git -C "$(dirname "$(readlink -f "$0")")" rev-parse --show-toplevel
