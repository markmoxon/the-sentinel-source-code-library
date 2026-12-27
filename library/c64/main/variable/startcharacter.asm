\ ******************************************************************************
\
\       Name: startCharacter
\       Type: Variable
\   Category: Graphics
\    Summary: The character number at the start of each character row in the
\             character memory for the unscrolled game screen
\
\ ******************************************************************************

.startCharacter

 EQUB 0, 40, 80, 120, 160, 200  \ Rows 0 to 5
 EQUB 0, 40, 80, 120, 160, 200  \ Rows 6 to 11
 EQUB 0, 40, 80, 120, 160, 200  \ Rows 12 to 17
 EQUB 0, 40, 80, 120, 160, 200  \ Rows 18 to 23
 EQUB 40                        \ Row 24

