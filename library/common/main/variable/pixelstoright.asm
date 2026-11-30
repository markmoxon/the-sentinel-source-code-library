\ ******************************************************************************
\
\       Name: pixelsToRight
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel byte with all the pixels to the right of position X set
\
\ ******************************************************************************

.pixelsToRight

IF _BBC_VERSION

 EQUB %01110111
 EQUB %00110011
 EQUB %00010001
 EQUB %00000000

ELIF _C64_VERSION

 EQUB %00111111
 EQUB %00001111
 EQUB %00000011
 EQUB %00000000

ENDIF

