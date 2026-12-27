\ ******************************************************************************
\
\       Name: branchOffset
\       Type: Variable
\   Category: Graphics
\    Summary: The offset with which to modify the BCC instructions that fetch
\             the starting numbers for the scrolling process in ScrollCharacters
\
\ ******************************************************************************

.branchOffset

 EQUB char3 - char2 - 2 \ Direction 0 = BCC char3 (pan right, scroll left)

 EQUB char4 - char2 - 2 \ Direction 1 = BCC char4 (pan left, scroll right)

 EQUB char6 - char2 - 2 \ Direction 2 = BCC char6 (pan up, scroll down)

 EQUB char5 - char2 - 2 \ Direction 3 = BCC char5 (pan down, scroll up)

