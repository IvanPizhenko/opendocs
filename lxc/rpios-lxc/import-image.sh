#!/bin/bash
set -euo pipefail

a=$(tar -xOf meta.tar.xz metadata.yaml | egrep '^x-import-alias:' | cut -f2 -d' ')
a="${a#"${a%%[![:space:]]*}"}"
a="${a%"${a##*[![:space:]]}"}"

echo "Importing image..."
echo "alias: $a"

lxc image import meta.tar.xz rootfs.tar.xz --alias "$a"

echo ""
echo "Import done."
echo ""

lxc image list

echo ""
