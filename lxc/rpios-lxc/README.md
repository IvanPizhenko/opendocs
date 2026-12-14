# Rapsberry Pi OS LXD Images

## License

All files in this folder are licensed under MIT License.
See file [LICENSE](LICENSE) for complete license text.

## Preparation Step for Raspberry Pi 5

If your host is a Raspberry Pi 5, Raspberry Pi OS 64-bit defaults to kernel_2712.img,
which uses a 16KB memory page size. 32-bit ARM binaries are not aligned for 16KB pages
and will immediately segfault.

Check your host's page size:

```shell
getconf PAGESIZE
```

If it outputs 16384 (Pi 5 default), you must switch the host to the standard 4KB-page 64-bit kernel
before running 32-bit containers:

1. Edit `/boot/firmware/config.txt` and add:

   ```ini
   kernel=kernel8.img
   ```

2. Reboot the host (`sudo reboot`).
3. Verify that `getconf PAGESIZE` now returns 4096.

NOTE: Pi 3, Pi 4, and Zero 2W already use kernel8.img / 4KB pages by default.

## Building Images

```shell
# 1. Download keys

./get-pgp-keys.sh

# 2. Prepare import script archive

tar xvfz import-image.tar.gz import-image.sh

# 3. Build images

if [ -f meta.tar.xz ]; then rm -f meta.tar.xz; fi
if [ -f rootfs.tar.xz ]; then rm -f meta.tar.xz; fi

sudo ./build-bookworm-armhf.sh
if [ -e _archive/rpios-bookworm-armhf ]; then rm -rf _archive/rpios-bookworm-armhf; fi
mkdir -p _archive/rpios-bookworm-armhf
mv -f meta.tar.xz _archive/rpios-bookworm-armhf
mv -f rootfs.tar.xz _archive/rpios-bookworm-armhf
cp -f import-image.tar.gz _archive/rpios-bookworm-armhf

sudo ./build-bookworm-arm64.sh
if [ -e _archive/rpios-bookworm-arm64 ]; then rm -rf _archive/rpios-bookworm-arm64; fi
mkdir -p _archive/rpios-bookworm-arm64
mv -f meta.tar.xz _archive/rpios-bookworm-arm64
mv -f rootfs.tar.xz _archive/rpios-bookworm-arm64
cp -f import-image.tar.gz _archive/rpios-bookworm-arm64
sudo ./build-bookworm-armhf.sh

if [ -e _archive/rpios-trixie-armhf ]; then rm -rf _archive/rpios-trixie-armhf; fi
mkdir -p _archive/rpios-trixie-armhf
mv -f meta.tar.xz _archive/rpios-trixie-armhf
mv -f rootfs.tar.xz _archive/rpios-trixie-armhf
cp -f import-image.tar.gz _archive/rpios-trixie-armhf

if [ -e _archive/rpios-trixie-arm64 ]; then rm -rf _archive/rpios-trixie-arm64; fi
mkdir -p _archive/rpios-trixie-arm64
mv -f meta.tar.xz _archive/rpios-trixie-arm64
mv -f rootfs.tar.xz _archive/rpios-trixie-arm64
cp -f import-image.tar.gz _archive/rpios-trixie-arm64

```

## Informational: How "distrobuilder" Runs Various Build Steps

```text
Downloading source
... unpacks base system ...

Managing repositories

Running hooks                                 trigger=post-unpack

Managing packages
... run apt-get update ....

Running hooks                                 trigger=post-update
... install packages ...

Running hooks                                 trigger=post-packages

Running generator                             generator=copy

Running generator                             generator=dump

Running generator                             generator=dump

Running hooks                                 trigger=post-files

Creating LXC image                            compression=xz
```
