\ ******************************************************************************
\
\       Name: clearPixelMask
\       Type: Variable
\   Category: Graphics
\    Summary: A table for converting a pixel number in the range 0 to 3 into a
\             screen mode 5 bit mask with that pixel's bits clear and others set
\
\ ******************************************************************************

.clearPixelMask

 EQUB %01110111         \ Pixel bit mask with all pixels set except pixel 0

 EQUB %10111011         \ Pixel bit mask with all pixels set except pixel 1

 EQUB %11011101         \ Pixel bit mask with all pixels set except pixel 2

 EQUB %11101110         \ Pixel bit mask with all pixels set except pixel 3

