#!/bin/bash
set -euo pipefail

sudo apt update
sudo apt install -y distrobuilder debootstrap squashfs-tools rsync gpg wget uuid
