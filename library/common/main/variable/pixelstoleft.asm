\ ******************************************************************************
\
\       Name: pixelsToLeft
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel byte with all the pixels to the left of position X set
\
\ ******************************************************************************

.pixelsToLeft

IF _BBC_VERSION

 EQUB %00000000
 EQUB %10001000
 EQUB %11001100
 EQUB %11101110

ELIF _C64_VERSION

 EQUB %00000000
 EQUB %11000000
 EQUB %11110000
 EQUB %11111100

ENDIF

