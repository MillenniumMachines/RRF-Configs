# Milo V1.5 - LDO Kit with Fly CDY-v3

## Not built any more

This configuration isn't built any more: TeamGloomy's RRF 3.7.1 has no FLY CDYv3 firmware, and the releases now bundle RRF 3.7.1 with nxt. Its last zip, with RRF 3.6.1 and MillenniumOS 0.5.1, is in the [v12.11.26-stable](https://github.com/MillenniumMachines/RRF-Configs/releases/tag/v12.11.26-stable) release. The files here are kept, but the shared `milo-v1.5/common` files have moved on to RRF 3.7.1 and nxt.

## Intro

Provided here is a known-good configuration for the hardware in the LDO kit for the Milo V1.5.

Speeds, currents and functionality are configured based on the kit. To use, follow the instructions in the main [README.md](../../README.md) file.

## Notes

The LDO kit comes with a toolsetter, but not a touch probe. If you have purchased a touch probe yourself, you will need to edit the `touchprobe.g` file after starting the board for the first time, to set the correct pin.
