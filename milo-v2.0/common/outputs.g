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
