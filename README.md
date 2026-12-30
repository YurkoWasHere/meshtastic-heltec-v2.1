# Meshtastic for Heltec LoRa32 V2.1

> [!WARNING]
> **Unofficial and unsupported.** The Meshtastic project does not support this firmware
> or actively support this board. Please don't ask them for help with these builds.
>
> **Do not use a battery with this board.** Power it from USB only. A Meshtastic member
> cited ["a ton of battery issues"](https://github.com/meshtastic/firmware/discussions/2864)
> and erratic crashes as reasons support was dropped. The charger runs whenever the board
> has 5V, and firmware cannot turn it off.
>
> **Use at your own risk.** This firmware comes with no warranty. By installing it, you
> accept responsibility for using it safely, responsibly and within your local radio
> regulations, and for any damage, injury or loss that results.

Unofficial automated builds of [meshtastic/firmware](https://github.com/meshtastic/firmware)
for the Heltec WiFi LoRa 32 V2.1, which upstream no longer actively supports.

Each day CI checks upstream's `develop` branch, applies `patches/`, and publishes a
release if upstream or the patches changed. `develop` is unreleased code, and builds
are not tested on hardware.

## Install

Attach the LoRa antenna first. Download all files from a release into one folder, then:

    # Full install. ERASES settings, channels and keys. Needs esptool and jq.
    bash device-install.sh -p /dev/ttyUSB0 -f firmware-heltec-v2_1-<version>.factory.bin

    # Update a board already running one of these builds. Keeps settings.
    bash device-update.sh -p /dev/ttyUSB0 -f firmware-heltec-v2_1-<version>.bin

## Patches

- `0001`: GPIO37 is the battery input, but was also set as GPS power enable. A board
  with older saved settings keeps the old value: set the GPS enable pin to 0 in the
  position settings, or do a full install.

To add one, edit an upstream checkout and save `git diff` as `patches/NNNN-name.patch`,
with a one-line description first. If a patch stops applying, the build fails rather
than releasing without it. Patches already merged upstream are skipped.

## Build a specific version

    gh workflow run build.yml -f ref=v2.8.4.518d1da

Meshtastic firmware is GPL-3.0; the source is the linked upstream commit plus `patches/`.
