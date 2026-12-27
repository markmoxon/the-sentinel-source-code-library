\ ******************************************************************************
\
\       Name: sightsDeltaHi
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel values to add to the coordinates of the sights sprite when
\             panning the screen (high bytes)
\
\ ******************************************************************************

.sightsDeltaHi

 EQUB HI(-8)            \ Direction 0 = -8 (pan right, scroll left)

 EQUB HI(8)             \ Direction 1 =  8 (pan left, scroll right)

