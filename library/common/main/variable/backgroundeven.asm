\ ******************************************************************************
\
\       Name: backgroundEven
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel bytes for even pixel rows in the screen background
\
\ ******************************************************************************

.backgroundEven

IF _BBC_VERSION

 EQUB %00000000         \ Background 0 = colour 0 (even)
                        \                colour 1 (odd)

 EQUB %00000000         \ Background 1 = colour 0 (even)
                        \                colour 0 (odd)

 EQUB %10101010         \ Background 2 = colour 3/0/3/0 (even)
                        \                colour 0/3/0/3 (odd)

 EQUB %00001111         \ Background 3 = colour 1 (even)
                        \                colour 1 (odd)

ELIF _C64_VERSION

 EQUB %00000000         \ Background 0 = colour 0 (even)
                        \                colour 1 (odd)

 EQUB %00000000         \ Background 1 = colour 0 (even)
                        \                colour 0 (odd)

 EQUB %10101010         \ Background 2 = colour 3/0/3/0 (even) ???
                        \                colour 0/3/0/3 (odd)

 EQUB %01010101         \ Background 3 = colour 1 (even) ???
                        \                colour 1 (odd)

ENDIF

