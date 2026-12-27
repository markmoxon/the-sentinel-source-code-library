\ ******************************************************************************
\
\       Name: updateOffsetLo
\       Type: Variable
\   Category: Screen buffer
\    Summary: The offset within screen memory for the player's landscape view
\             of the area to update following a scroll (low byte)
\
\ ******************************************************************************

.updateOffsetLo

 EQUB LO(320 - 8)       \ Direction 0 = 320 - 8 (pan right, scroll left)

 EQUB LO(0)             \ Direction 1 = 0 (pan left, scroll right)

 EQUB LO(0)             \ Direction 2 = 0 (pan up, scroll down)

 EQUB LO(320 * 23)      \ Direction 3 = 320 * 23 (pan down, scroll up)

