\ ******************************************************************************
\
\       Name: leftPixels
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel byte with all the pixels to the right of position X + 1 set,
\             to give the complementary pixel byte to pixelsToRight
\
\ ******************************************************************************

.leftPixels

IF _BBC_VERSION

 EQUB %10001000
 EQUB %11001100
 EQUB %11101110
 EQUB %11111111

ELIF _C64_VERSION

 EQUB %11000000
 EQUB %11110000
 EQUB %11111100
 EQUB %11111111

ENDIF

