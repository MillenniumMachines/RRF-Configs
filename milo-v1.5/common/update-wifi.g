; update-wifi.g - Default update script for WiFi module.

; Sometimes the SD card is not available when this file is run.
; M997 S1 tries to identify the WiFi module to update it with the
; correct firmware file. Since we build for specific board and WiFi
; module combinations, we can call M997 S1 P"..." with the correct
; firmware filename to avoid the error when calling this code during
; runonce.g.

; The file is the one RRF names for the module in board.txt (wifi.moduleType),
; for example WiFiModule_esp32eth.bin for the ESP32 WiFi/Ethernet adapter.
; Without a name from RRF, it's the module this zip was built for.

; Make sure the WiFi adapter is disabled
M552.1 S-1

var wiFiFirmwareType = { "%%WIFI_FIRMWARE_TYPE%%" }
if { exists(boards[0].wifiFirmwareFileName) && boards[0].wifiFirmwareFileName != null && boards[0].wifiFirmwareFileName != "" }
    set var.wiFiFirmwareType = { boards[0].wifiFirmwareFileName }

if { var.wiFiFirmwareType != "" }
    echo {"Updating " ^ var.wiFiFirmwareType ^ " WiFi firmware."}
    M997 S1 P{var.wiFiFirmwareType}
else
    echo { "WiFi firmware type not set, attempting automatic firmware update." }
    M997 S1