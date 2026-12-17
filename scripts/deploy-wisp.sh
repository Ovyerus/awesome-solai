#!/bin/sh
set -eu

: "${WISP_HANDLE:?Set WISP_HANDLE to the AT Protocol account that owns the site}"
: "${WISPCTL_APP_PASSWORD:?Set WISPCTL_APP_PASSWORD to a dedicated AT Protocol app password}"

exec npx -y wispctl@2.1.2 deploy --path ./site --site awesome-solai --yes "$@" -- "$WISP_HANDLE"