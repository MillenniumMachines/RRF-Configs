# Millennium Machines RepRapFirmware Configurations

## Intro

RepRapFirmware provides the simplest approach to powerful machining functionality in a package that still feels familiar to those of us with a 3D printing background. To get up and running with your Millennium Machine as quickly as possible, we provide known-good RRF configurations for endorsed setups, including for those produced by kit manufacturers and our suggested BOM electronics.

## Machines

Each release has a zip for these machines, all with a BTT Scylla v1.0 mainboard:

- Milo V2.0 and Miley V2.0 (Universal Electronics Box), 24V and 48V
- Milo V1.5 built from the LDO kit, 24V and 48V

Each zip contains RepRapFirmware 3.7.1 for the Scylla, firmware for its WiFi module, Duet Web Control 3.7.1, the configuration for the machine, and [nxt](https://github.com/MillenniumMachines/MOS-nxt), which replaces MillenniumOS. [Installing nxt](https://millenniummachines.github.io/docs/nxt/install/) goes through the install step by step.

If your Scylla has TeamGloomy's [ESP32 WiFi/Ethernet adapter](https://teamgloomy.github.io/adapters_esp32eth.html) in place of the WiFi module, change `wifi.moduleType` in `sys/board.txt` to `esp32eth` before the first boot, so the adapter gets its own firmware. It then starts the `Milo` WiFi network like the WiFi module does. To use its Ethernet port afterwards, see the comments in `sys/network.g.example`.

The configurations for the FLY CDYv3 and SKR3 boards aren't built any more: TeamGloomy's RRF 3.7.1 has no FLY CDYv3 firmware. Their last zips, with RRF 3.6.1 and MillenniumOS, are in the [v12.11.26-stable](https://github.com/MillenniumMachines/RRF-Configs/releases/tag/v12.11.26-stable) release.

### Coming from MillenniumOS

Releases up to [v15.11.26-prerelease](https://github.com/MillenniumMachines/RRF-Configs/releases/tag/v15.11.26-prerelease) bundle MillenniumOS 0.5.1 on RRF 3.6.1. To move to nxt, follow [Upgrading from MillenniumOS](https://millenniummachines.github.io/docs/nxt/upgrade_from_millenniumos/).

## Usage

These configurations are designed to be zero-touch. Simply download the correct Zip file from the Releases page for your setup, extract it to the root of your freshly FAT-formatted SD card and place it into the machine.

On first boot, the machine will flash the included version of RepRapFirmware, update the WiFi device and then configure a WiFi Access Point, named after the machine (e.g. `Milo` for a Milo Desktop CNC Mill). This process will take up to 5 minutes, and it will not be possible to tell if it has worked or not until the WiFi network has appeared.

The password for the WiFi network is always `millenniummachines`, and Duet Web Control will be available at [http://192.168.40.1](http://192.168.40.1). Both of these settings can be changed via the configuration once you have connected to the access point for the first time.

You can also configure the machine to connect to your own home WiFi, as described in [Join your WiFi network](https://millenniummachines.github.io/docs/nxt/install/#join-your-wifi-network-optional).

### Warning

If your machine is already configured and running, please note that extracting this Zip to your SD card or uploading it to Duet Web Control will overwrite your current settings - including any modifications you made. There is no easy way to avoid this so it is up to you to track your RRF configuration and make sure you don't overwrite any local modifications.

## Notes

The releases for these configurations bundle firmware binaries from both [TeamGloomy](https://github.com/gloomyandy/RepRapFirmware) and [Duet3D](https://github.com/duet3d/RepRapFirmware) to make the install process seamless.

We are eternally grateful for their work on RepRapFirmware, the support they provide, and the time spent assisting in the development of these configurations.
