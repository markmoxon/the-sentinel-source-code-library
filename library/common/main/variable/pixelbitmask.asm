\ ******************************************************************************
\
\       Name: pixelBitMask
\       Type: Variable
\   Category: Graphics
\    Summary: A table for converting a pixel number in the range 0 to 3 into a
\             screen mode 5 bit mask with that pixel's bits set and others clear
\
\ ******************************************************************************

.pixelBitMask

IF _BBC_VERSION

 EQUB %10001000         \ Pixel bit mask with pixel 0 set

 EQUB %01000100         \ Pixel bit mask with pixel 1 set

 EQUB %00100010         \ Pixel bit mask with pixel 2 set

 EQUB %00010001         \ Pixel bit mask with pixel 3 set

ELIF _C64_VERSION

 EQUB %11000000         \ Pixel bit mask with pixel 0 set ???

 EQUB %00110000         \ Pixel bit mask with pixel 1 set

 EQUB %00001100         \ Pixel bit mask with pixel 2 set

 EQUB %00000011         \ Pixel bit mask with pixel 3 set

ENDIF

