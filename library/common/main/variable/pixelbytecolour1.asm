\ ******************************************************************************
\
\       Name: pixelByteColour1
\       Type: Variable
\   Category: Graphics
\    Summary: A table for converting a pixel number in the range 0 to 3 into a
\             screen mode 5 pixel byte with that pixel set to colour 1 (%01)
\
\ ******************************************************************************

.pixelByteColour1

IF _BBC_VERSION

 EQUB %00001000         \ Pixel byte with pixel 0 set to colour 1

 EQUB %00000100         \ Pixel byte with pixel 1 set to colour 1

 EQUB %00000010         \ Pixel byte with pixel 2 set to colour 1

 EQUB %00000001         \ Pixel byte with pixel 3 set to colour 1

ELIF _C64_VERSION

 EQUB %01000000         \ Pixel byte with pixel 0 set to colour 1

 EQUB %00010000         \ Pixel byte with pixel 1 set to colour 1

 EQUB %00000100         \ Pixel byte with pixel 2 set to colour 1

 EQUB %00000001         \ Pixel byte with pixel 3 set to colour 1

ENDIF

