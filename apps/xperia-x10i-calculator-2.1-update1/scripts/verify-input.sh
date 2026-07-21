#!/usr/bin/env bash
set -euo pipefail

EXPECTED_SHA256="1bc7d53b8b4d9626dec99db4cb13fa092a1e159410ff5da0c4509d2dcbc54d55"

if [[ $# -ne 1 ]]; then
  printf 'Usage: %s ORIGINAL.apk\n' "$0" >&2
  exit 2
fi

actual="$(shasum -a 256 "$1" | awk '{print $1}')"
if [[ "$actual" != "$EXPECTED_SHA256" ]]; then
  printf 'Input mismatch.\nExpected: %s\nActual:   %s\n' \
    "$EXPECTED_SHA256" "$actual" >&2
  exit 1
fi

printf 'Input verified: %s\n' "$actual"
