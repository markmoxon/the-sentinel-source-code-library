\ ******************************************************************************
\
\       Name: screenDelta
\       Type: Variable
\   Category: Graphics
\    Summary: The values to add to xScreenOffset and yScreenOffset when panning
\             the screen
\
\ ******************************************************************************

.screenDelta

 EQUB 1                 \ Direction 0 =  1 (pan right, scroll left)

 EQUB -1                \ Direction 1 = -1 (pan left, scroll right)

 EQUB -1                \ Direction 2 = -1 (pan up, scroll down)

 EQUB 1                 \ Direction 3 =  1 (pan down, scroll up)

