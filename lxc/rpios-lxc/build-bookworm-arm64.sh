#!/bin/bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "$0: This script must be run as super-user." >&2
  exit 1
fi

base="rpios-bookworm-arm64"
exec ./_build_image.sh "${base}.spec.yaml" "${base}.metadata.yaml"
