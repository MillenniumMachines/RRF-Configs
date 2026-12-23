; toolsetter.g - Configures an optional toolsetter.
; NO type: !PE_7. For an NC type, remove the ! (PE_7).
; Probing at F200:50, as nxt's board pack: nxt measures tools at these speeds.
M558 K1 P8 C"!PE_7" H8 A3 S0.01 T2500 F200:50
