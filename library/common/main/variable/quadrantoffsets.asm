\ ******************************************************************************
\
\       Name: quadrantOffsets
\       Type: Variable
\   Category: Drawing the landscape
\    Summary: Offsets into the tile view data tables for the four different
\             viewing directions
\
\ ******************************************************************************

.quadrantOffsets

 EQUB 0                 \ Looking at 12 o'clock (front left corner)

 EQUB 1                 \ Looking at 3 o'clock (front right corner)

 EQUB 32 + 1            \ Looking at 6 o'clock (rear right corner)

 EQUB 32                \ Looking at 9 o'clock (rear left corner)

