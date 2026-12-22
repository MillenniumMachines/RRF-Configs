#!/usr/bin/env bash

# Get directory of this script
SD=$(dirname "$0")

# Include common variables
source ${SD}/release-common.env

# Source build function
source ${SD}/functions.sh

# Create cache dir so we don't download
# the same files for each release.
make_cache_dir

ENABLE_RNOTES="aww yiss"

# Add release notes header
rm -f "${RNOTES_PATH}"
cat <<-EOF >>"${RNOTES_PATH}"
	# Release ${COMMIT_ID}

	These zips bundle RepRapFirmware 3.7.1, Duet Web Control 3.7.1 and [nxt](https://github.com/MillenniumMachines/MOS-nxt), which replaces MillenniumOS. nxt 0.7.0 is a release candidate, so this is a **prerelease for testing**. If something doesn't work on your machine, or you'd change something, please [open an issue](https://github.com/MillenniumMachines/RRF-Configs/issues).

	The MillenniumOS zips (RRF 3.6.1) stay in [v12.11.26-stable](https://github.com/MillenniumMachines/RRF-Configs/releases/tag/v12.11.26-stable) for Milo V1.5, including the FLY CDYv3 and SKR3 boards, which aren't built any more, and in [v15.11.26-prerelease](https://github.com/MillenniumMachines/RRF-Configs/releases/tag/v15.11.26-prerelease) for Milo V2.0.

	## Installing
	* Extract the zip for your machine to the root of a freshly formatted SD card. [Installing nxt](https://millenniummachines.github.io/docs/nxt/install/) goes through it step by step, including the first nxt setup.
	* With TeamGloomy's [ESP32 WiFi/Ethernet adapter](https://teamgloomy.github.io/adapters_esp32eth.html) in place of the WiFi module, change \`wifi.moduleType\` in \`sys/board.txt\` to \`esp32eth\` before the first boot.

	## Upgrading
	* **From MillenniumOS:** follow [Upgrading from MillenniumOS](https://millenniummachines.github.io/docs/nxt/upgrade_from_millenniumos/). It starts from a new SD card and brings your MillenniumOS settings across.
	* **From an earlier nxt zip:** you can upload any of these release zip files from Duet Web Control (DWC), via the "Files -> System" link in the menu. This will overwrite any changes you have made to the SD card outside of the user-config.g file, so please ensure you have a backup of any custom files you want to keep. nxt's own settings are in \`nxt-user-vars.g\`, which the zips don't contain.
	* **NOTE**: If you upload the file via DWC and click 'Yes' to upgrade, the WiFi module will be flashed twice. There is currently no way around this, we need to do this to support extracting the file directly to the SD card for initial installations.
	* The first time your machine reboots after installing the new release, it will switch back into Access Point mode and will _not_ connect to your WiFi network if it was configured to do so - this is because WiFi network details might be wiped when the WiFi module is updated, and bringing the board back up in AP mode allows recovery without having to connect over USB.
	* You can connect to the access point as described in [Connect to Duet Web Control](https://millenniummachines.github.io/docs/nxt/install/#connect-to-duet-web-control), and check if your WiFi network details need to be re-added using [M587](https://millenniummachines.github.io/docs/nxt/install/#join-your-wifi-network-optional).
	* You may then reboot, and the machine will revert to the existing configuration in \`network-default.g\` or \`network.g\` (if you have one).
	* Please see below for details of what is included in each release.

	## Milo V1.5

EOF

# Build the release package for this machine
load_release "milo-v1.5" "ldo-kit-scylla-v1.0-24v"
build_release

load_release "milo-v1.5" "ldo-kit-scylla-v1.0-48v"
build_release

# The FLY CDYv3 and SKR3 configurations aren't built any more: TeamGloomy's
# RRF 3.7.1 has no FLY CDYv3 firmware. Their last zips (RRF 3.6.1 with
# MillenniumOS) are in v12.11.26-stable.

cat <<-EOF >>"${RNOTES_PATH}"
	## Milo V2.0

	These Milo 2.0 and Miley 2.0 configurations haven't been tested on every machine yet.

EOF

load_release "milo-v2.0" "milo-scylla-v1.0-24v"
build_release

load_release "milo-v2.0" "milo-scylla-v1.0-48v"
build_release

load_release "milo-v2.0" "miley-scylla-v1.0-24v"
build_release

load_release "milo-v2.0" "miley-scylla-v1.0-48v"
build_release

clean_cache_dir