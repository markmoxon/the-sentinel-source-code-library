\ ******************************************************************************
\
\       Name: setPixelMask
\       Type: Variable
\   Category: Graphics
\    Summary: A table for converting a pixel number in the range 0 to 3 into a
\             screen bit mask with that pixel's bits set and others clear
\
\ ******************************************************************************

.setPixelMask

IF _BBC_VERSION

 EQUB %10001000         \ Pixel bit mask with all pixels clear except pixel 0

 EQUB %01000100         \ Pixel bit mask with all pixels clear except pixel 1

 EQUB %00100010         \ Pixel bit mask with all pixels clear except pixel 2

 EQUB %00010001         \ Pixel bit mask with all pixels clear except pixel 3

ELIF _C64_VERSION

 EQUB %11000000         \ Pixel bit mask with all pixels clear except pixel 0

 EQUB %00110000         \ Pixel bit mask with all pixels clear except pixel 1

 EQUB %00001100         \ Pixel bit mask with all pixels clear except pixel 2

 EQUB %00000011         \ Pixel bit mask with all pixels clear except pixel 3

ENDIF

