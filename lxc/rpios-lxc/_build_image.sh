#!/bin/bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "$0: Invalid number of argumnets." >&2
  echo "Usage: $0 SPECIFICATIOB_FILE METADATA_FILE" >&2
  exit 1
fi

if [[ $EUID -ne 0 ]]; then
  echo "$0: This script must be run as super-user." >&2
  exit 1
fi

dt_start=$(date -u +%s)
dt_start_str=$(date -d "@${dt_start}")

wd=$(realpath "$PWD")
IFS='/' read -ra pp0 <<< "$wd"
pp=()
for item in "${pp0[@]}"; do
  if [[ -n "$item" ]]; then
    pp+=("$item")
  fi
done

if [[ ${#pp[@]} -lt 1 ]]; then
  echo "$0: Invalid path ($wd). Must not be a filesytem root directory." >&2
  exit 1
fi

if [[ ${pp[0]} == "home" ]]; then
  n=2
elif [[ ${pp[0]} == "root" ]]; then
  n=1
else
  echo "$0: Invalid path ($wd). Must be directory under /home or /root" >&2
  exit 1
fi

if [[ ${#pp[@]} -lt $n ]]; then
  echo "$0: Invalid path ($wd). Must be at least $n directory levels." >&2
  exit 1
fi

user=""
if [[ ${pp[0]} == "home" ]]; then
  user="${pp[1]}"
else
  user="root"
fi

spec=$(realpath "$1")
metadata=$(realpath "$2")

echo ""
echo "================== BUILDING IMAGE ========================"
echo ""
echo "Started on: ${dt_start_str}"
echo "User: ${user}"
echo ""
echo "Working directory: $wd"
echo "Image specification file: $spec"
echo "Metadata file: $metadata"
echo ""
distrobuilder build-lxc "$spec"
cd "$wd"
echo ""
echo "=========================================================="
echo ""

meta="meta.tar.xz"
if tar -tf "$meta" | grep -xF "metadata.yaml"; then
  echo "Metadata file is already present in the ${meta}."
else
  echo "Metadata file not present in the ${meta}. Adding it..."
  u=$(uuid)
  dt=$(date -u +%s)
  s="$u-$dt"
  mkdir -p "/tmp/meta-fix-$s"
  pushd "/tmp/meta-fix-$s"
  tar -xaf "$wd/${meta}"
  cp -f "$metadata" metadata.yaml.tmp
  sed -i "s|@@CREATION_DATE@@|$dt|g" metadata.yaml.tmp
  mv -f metadata.yaml.tmp metadata.yaml
  tar -cJf "$wd/${meta}" *
  popd
  rm -rf "/tmp/meta-fix-$s"
fi

if [[ "${user}" != "root" ]]; then
  chown "${user}:${user}" meta.tar.xz
  chown "${user}:${user}" rootfs.tar.xz
fi

dt_end=$(date -u +%s)
dt_end_str=$(date -d "@${dt_end}")
d=$((dt_end - dt_start))
df=$(printf '%02d:%02d:%02d\n' $((d / 3600)) $(((d % 3600) / 60)) $((d % 60)))

echo ""
echo "Finished on: ${dt_end_str}"
echo ""
echo "ELAPSED: $df ($d s)"
echo ""
