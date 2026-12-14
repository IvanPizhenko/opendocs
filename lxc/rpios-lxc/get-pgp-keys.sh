#!/bin/bash
set -euo pipefail

if [[ $# -gt 0 ]]; then
  if [[ "$1" == "-R" ]]; then
    echo "Removing existing keys..."
    rm -f raspberrypi-archive-keyring.gpg || true
    rm -f raspbian-archive-keyring.gpg || true
  fi
fi

if [[ ! -f raspberrypi-archive-keyring.gpg ]]; then
  echo "Getting raspberrypi-archive-keyring.gpg ..."
  wget https://raw.githubusercontent.com/raspberrypi/rpi-image-gen/master/keydir/raspberrypi-archive-keyring.gpg
fi

if [[ ! -f raspbian-archive.gpg ]]; then
  echo "Getting raspberrypi-archive.gpg ..."
  wget -qO- https://raspbian.raspberrypi.com/raspbian/raspberrypi.gpg.key | gpg --dearmor > raspbian-archive-keyring.gpg
fi
