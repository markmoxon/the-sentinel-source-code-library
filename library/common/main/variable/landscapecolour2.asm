\ ******************************************************************************
\
\       Name: landscapeColour2
\       Type: Variable
\   Category: Landscape
\    Summary: Physical colours for colour 2 in the game palette for the
\             different numbers of enemies
\  Deep dive: Adding enemies and trees to the landscape
\
\ ******************************************************************************

.landscapeColour2

IF _BBC_VERSION

 EQUB 7                 \ Enemy count = 1: blue, black, white, green

 EQUB 3                 \ Enemy count = 2: blue, black, yellow, red

 EQUB 6                 \ Enemy count = 3: blue, black, cyan, yellow

 EQUB 1                 \ Enemy count = 4: blue, black, red, cyan

 EQUB 7                 \ Enemy count = 5: blue, black, white, red

 EQUB 3                 \ Enemy count = 6: blue, black, yellow, cyan

 EQUB 6                 \ Enemy count = 7: blue, black, cyan, red

 EQUB 1                 \ Enemy count = 8: blue, black, red, yellow

ELIF _C64_VERSION

 EQUB 1                 \ Enemy count = 1: blue, black, white, green ???

 EQUB 7                 \ Enemy count = 2: blue, black, yellow, red

 EQUB 3                 \ Enemy count = 3: blue, black, cyan, yellow

 EQUB 2                 \ Enemy count = 4: blue, black, red, cyan

 EQUB 1                 \ Enemy count = 5: blue, black, white, red

 EQUB 7                 \ Enemy count = 6: blue, black, yellow, cyan

 EQUB 3                 \ Enemy count = 7: blue, black, cyan, red

 EQUB 2                 \ Enemy count = 8: blue, black, red, yellow

ENDIF

