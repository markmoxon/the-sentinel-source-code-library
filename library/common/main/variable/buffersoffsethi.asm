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

 EQUB HI(0)             \ Left row buffer

 EQUB HI(96)            \ Right row buffer

 EQUB HI(0)             \ Column buffer

