\ ******************************************************************************
\
\       Name: sightsDeltaLo
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel values to add to the coordinates of the sights sprite when
\             panning the screen (low bytes)
\
\ ******************************************************************************

.sightsDeltaLo

 EQUB LO(-8)            \ Direction 0 = -8 (pan right, scroll left)

 EQUB LO(8)             \ Direction 1 =  8 (pan left, scroll right)

 EQUB LO(8)             \ Direction 2 =  8 (pan up, scroll down)

 EQUB LO(-8)            \ Direction 3 = -8 (pan down, scroll up)

