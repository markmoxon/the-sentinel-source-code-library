\ ******************************************************************************
\
\       Name: characterDelta
\       Type: Variable
\   Category: Graphics
\    Summary: The values to add to xCharacterOffset and yCharacterOffset when
\             panning the screen
\
\ ******************************************************************************

.characterDelta

 EQUB 39                \ Direction 0 = 39 (pan right, scroll left)

 EQUB 0                 \ Direction 1 =  0 (pan left, scroll right)

 EQUB 0                 \ Direction 2 =  0 (pan up, scroll down)

 EQUB 23                \ Direction 3 = 23 (pan down, scroll up)

