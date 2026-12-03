\ ******************************************************************************
\
\       Name: updateOffsetHi
\       Type: Variable
\   Category: Screen buffer
\    Summary: The offset within screen memory for the player's landscape view
\             of the area to update following a scroll (high byte)
\
\ ******************************************************************************

.updateOffsetHi

IF _BBC_VERSION

 EQUB HI(320 - 8)       \ Direction 0 = 320 - 8 (pan right, scroll left)
 EQUB HI(0)             \ Direction 1 = 0 (pan left, scroll right)
 EQUB HI(0)             \ Direction 2 = 0 (pan up, scroll down)
 EQUB HI(320 * 23)      \ Direction 3 = 320 * 23 (pan down, scroll up)

ELIF _C64_VERSION

 EQUB HI(295)           \ Direction 0 = 295 (pan right, scroll left) ???
 EQUB HI(-256)          \ Direction 1 = -256 (pan left, scroll right)
 EQUB HI(-256)          \ Direction 2 = -256 (pan up, scroll down)
 EQUB HI(279)           \ Direction 3 = 279 (pan down, scroll up)

ENDIF

