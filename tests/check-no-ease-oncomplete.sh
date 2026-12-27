#!/bin/bash
# Guard for the CLAUDE.md rule "NEVER use ease() + onComplete".
# An onComplete callback on an actor ease can fire during a GC sweep and
# deadlock the compositor; follow-up work belongs in GLib.timeout_add().
# Fails (exit 1) if any shipped .js file passes an onComplete callback.

set -euo pipefail

ROOT="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

hits=$(grep -nE '\bonComplete\b' "$ROOT"/*.js || true)
if [ -n "$hits" ]; then
    echo "check-no-ease-oncomplete: onComplete found (use ease() + GLib.timeout_add instead):" >&2
    echo "$hits" >&2
    exit 1
fi
echo "check-no-ease-oncomplete: ok"
