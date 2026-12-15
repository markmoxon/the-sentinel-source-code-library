\ ******************************************************************************
\
\       Name: buffersOffsetLo
\       Type: Variable
\   Category: Screen buffer
\    Summary: An offset to add to the address of the right column screen buffer
\             (low byte)
\
\ ******************************************************************************

.buffersOffsetLo

 EQUB LO(0)             \ Left row buffer

 EQUB LO(96)            \ Right row buffer

 EQUB LO(0)             \ Column buffer

IF _C64_VERSION

 EQUB LO(160)           \ Overflow buffer for drawing wide objects

ENDIF
