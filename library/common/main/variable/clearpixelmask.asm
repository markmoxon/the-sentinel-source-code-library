\ ******************************************************************************
\
\       Name: clearPixelMask
\       Type: Variable
\   Category: Graphics
\    Summary: A table for converting a pixel number in the range 0 to 3 into a
\             screen bit mask with that pixel's bits clear and others set
\
\ ******************************************************************************

.clearPixelMask

IF _BBC_VERSION

 EQUB %01110111         \ Pixel bit mask with all pixels set except pixel 0

 EQUB %10111011         \ Pixel bit mask with all pixels set except pixel 1

 EQUB %11011101         \ Pixel bit mask with all pixels set except pixel 2

 EQUB %11101110         \ Pixel bit mask with all pixels set except pixel 3

ELIF _C64_VERSION

 EQUB %00111111         \ Pixel bit mask with all pixels set except pixel 0

 EQUB %11001111         \ Pixel bit mask with all pixels set except pixel 1

 EQUB %11110011         \ Pixel bit mask with all pixels set except pixel 2

 EQUB %11111100         \ Pixel bit mask with all pixels set except pixel 3

ENDIF

