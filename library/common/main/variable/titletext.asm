\ ******************************************************************************
\
\       Name: titleText
\       Type: Variable
\   Category: Title screen
\    Summary: The text to draw on the title screen
\  Deep dive: Drawing the title screens
\             Drawing 3D text using blocks
\
\ ******************************************************************************

.titleText

 EQUB %10000000 + 4     \ Move to tile coordinate (4, 21), towards the back of
 EQUB %11000000 + 21    \ the landscape

 EQUS "THE"             \ Draw "THE" in 3D text blocks

 EQUB %10000000 + 0     \ Move to tile coordinate (0, 7), which is further
 EQUB %11000000 + 7     \ forward and a bit to the left

 EQUS "SENTINEL"        \ Draw "SENTINEL" in 3D text blocks

