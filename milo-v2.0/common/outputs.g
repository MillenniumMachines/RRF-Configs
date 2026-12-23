; outputs.g - Configures general-purpose outputs on the Scylla

; These are the outputs nxt's Configuration offers for coolant and
; accessories, with the numbers it uses. Use them with M42 P<n> S<value>.
; aux1 (PA_5) is the cabinet fan in fans.g, so it isn't set up here.
; The relay (PD_5) is the Safety Net power port in estop.g.

; aux0
M950 P0 C"PA_4"

; aux2
M950 P2 C"PA_6"

; Coolant
M950 P3 C"PC_4"

; Mist
M950 P4 C"PA_7"

; LED strip on the RGB header, for nxt's RGB / Work Light: a NeoPixel
; (WS2812) RGB strip of up to 60 LEDs. nxt uses the strip as it's set up
; here, so its own strip type and colour order settings don't change it.
; For another strip, put your own line in user-config.g, which replaces
; this one, for example an RGBW strip of 90 LEDs: M950 E0 C"PD_6" T2 U90
; (K sets the colour order).
M950 E0 C"PD_6"
