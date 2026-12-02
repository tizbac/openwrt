# ETI device profiles

Ready-to-use OpenWrt 25.12 configuration templates for the devices we ship.

| Profile | Target | Device | Template |
|---|---|---|---|
| `wg3526-unifi` | ramips / mt7621 | Zbtlink ZBT-WG3526 (16M) | `profiles/wg3526-unifi.config` |
| `unifiac-iw` | ath79 / generic | Ubiquiti UniFi AC IW | `profiles/unifiac-iw.config` |
| `unifiac-all` | ath79 / generic | UniFi AC IW, Pro, Mesh Pro, Lite, LR, Mesh, UK Ultra | `profiles/unifiac-all.config` |
| `eap225` | ath79 / generic | TP-Link EAP225 v1/v3/v4, EAP225-Outdoor v1/v3, EAP225-Wall v2 | `profiles/eap225.config` |

Both profiles include the custom `unifi` client package from the
`etitech` feed (`feeds.conf.default`).

## Building

```sh
cp profiles/wg3526-unifi.config .config
make oldconfig          # only needed if the template is older than the tree
make -j$(nproc)
# image: bin/targets/ramips/mt7621/openwrt-ramips-mt7621-zbtlink_zbt-wg3526-16m-squashfs-sysupgrade.bin
```

```sh
cp profiles/unifiac-iw.config .config
make oldconfig
make -j$(nproc)
# image: bin/targets/ath79/generic/openwrt-ath79-generic-ubnt_unifiac-iw-squashfs-sysupgrade.bin
```

`profiles/build.sh <profile>` does the same in one step:

```sh
./profiles/build.sh unifiac-all
```

## Wipe images

Every UniFi AC board (qca9563) also produces
`...-squashfs-wipe.bin`: the sysupgrade image padded to the exact size of the
`firmware` partition (`0x070000` + `0xf20000` = 15859712 bytes).  It is meant
to be written to a board that is already running, replacing the whole
partition, kernel, rootfs and sysupgrade metadata:

```sh
mtd write openwrt-ath79-generic-ubnt_unifiac-pro-squashfs-wipe.bin firmware
reboot
```

Do not feed it to `sysupgrade`: the padding sits after the image metadata.

The TP-Link EAP225 boards do not need a padded image: OpenWrt already builds
`...-squashfs-factory.bin` for them, which is the image the stock TP-Link web
interface accepts, i.e. the "flash it on a running AP" image.

`profiles/wg3526-unifi-24.10.config` is the archived OpenWrt 24.10 config that
the 25.12 template was derived from, and the `*-packages-*.txt` files are the
enabled-package lists used to verify that the package set survived the bump.
