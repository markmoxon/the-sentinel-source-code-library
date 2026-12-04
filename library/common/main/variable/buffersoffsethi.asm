\ ******************************************************************************
\
\       Name: buffersOffsetHi
\       Type: Variable
\   Category: Screen buffer
\    Summary: An offset to add to the address of the right column screen buffer
\             (low byte)
\
\ ******************************************************************************

.buffersOffsetHi

IF _BBC_VERSION

 EQUB HI(0)             \ Left row buffer

 EQUB HI(96)            \ Right row buffer

 EQUB HI(0)             \ Column buffer

ELIF _C64_VERSION

 EQUB &A0, 0, 0, 0, 0   \ This variable is unused in this version of the game

ENDIF

