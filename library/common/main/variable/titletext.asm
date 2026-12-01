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

IF _BBC_VERSION

 EQUB %10000000 + 4     \ Move to tile coordinate (4, 21), towards the back of
 EQUB %11000000 + 21    \ the landscape

ELIF _C64_VERSION

 EQUB %10000000 + 8     \ Move to tile coordinate (8, 21), towards the back of
 EQUB %11000000 + 21    \ the landscape

ENDIF

 EQUS "THE"             \ Draw "THE" in 3D text blocks

 EQUB %10000000 + 0     \ Move to tile coordinate (0, 7), which is further
 EQUB %11000000 + 7     \ forward and a bit to the left

IF _BBC_VERSION

 EQUS "SENTINEL"        \ Draw "SENTINEL" in 3D text blocks

ELIF _C64_VERSION

 EQUS " SENTRY "        \ Draw " SENTRY " in 3D text blocks

ENDIF

