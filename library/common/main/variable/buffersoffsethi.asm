\ ******************************************************************************
\
\       Name: buffersOffsetHi
\       Type: Variable
\   Category: Screen buffer
\    Summary: An offset to add to the address of the right column screen buffer
\             (high byte)
\
\ ******************************************************************************

.buffersOffsetHi

 EQUB HI(0)             \ Left row buffer

 EQUB HI(96)            \ Right row buffer

 EQUB HI(0)             \ Column buffer

IF _C64_VERSION

 EQUB HI(160)           \ Overflow buffer for drawing wide objects

ENDIF

