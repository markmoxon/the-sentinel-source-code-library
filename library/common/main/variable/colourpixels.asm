\ ******************************************************************************
\
\       Name: colourPixels
\       Type: Variable
\   Category: Graphics
\    Summary: A table that maps logical colours 0 to 3 to a four-pixel byte in
\             that colour
\
\ ******************************************************************************

.colourPixels

IF _BBC_VERSION

 EQUB %00000000         \ Four pixels of colour 0

 EQUB %00001111         \ Four pixels of colour 1

 EQUB %11110000         \ Four pixels of colour 2

 EQUB %11111111         \ Four pixels of colour 3

ELIF _C64_VERSION

 EQUB %00000000         \ Four pixels of colour 0 ???

 EQUB %01010101         \ Four pixels of colour 1

 EQUB %10101010         \ Four pixels of colour 2

 EQUB %11111111         \ Four pixels of colour 3

ENDIF

