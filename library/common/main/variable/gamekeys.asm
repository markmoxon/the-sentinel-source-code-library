\ ******************************************************************************
\
\       Name: gameKeys
\       Type: Variable
\   Category: Keyboard
IF _BBC_VERSION
\    Summary: Negative inkey values for the game keys
ELIF _C64_VERSION
\    Summary: Key numbers for the game keys
ENDIF
\  Deep dive: The key logger
\
IF _BBC_VERSION
\ ------------------------------------------------------------------------------
\
\ For a full list of negative inkey values, see Appendix C of the "Advanced User
\ Guide for the BBC Micro" by Bray, Dickens and Holmes.
\
ELIF _C64_VERSION
\ ------------------------------------------------------------------------------
\
\ This table contains key numbers in the following format:
\
\   * Bits 0-2 contain the column number of the key in the keyboard matrix
\
\   * Bits 3-5 contain the row number of the key on the keyboard matrix
\
\   * Bits 6-7 are clear
\
\ The keyboard matrix layout can be seen at https://sta.c64.org/cbm64kbdlay.html
\
ENDIF
\ ******************************************************************************

.gameKeys

IF _BBC_VERSION

 EQUB &AE               \ Negative inkey value for "S" (pan left)
 EQUB &CD               \ Negative inkey value for "D" (pan right)
 EQUB &A9               \ Negative inkey value for "L" (pan up)
 EQUB &99               \ Negative inkey value for "," (pan down)
 EQUB &BE               \ Negative inkey value for "A" (absorb)
 EQUB &EF               \ Negative inkey value for "Q" (transfer)
 EQUB &CC               \ Negative inkey value for "R" (create robot)
 EQUB &DC               \ Negative inkey value for "T" (create tree)
 EQUB &9B               \ Negative inkey value for "B" (create boulder)
 EQUB &AB               \ Negative inkey value for "H" (hyperspace)
 EQUB &DB               \ Negative inkey value for "7" (volume down)
 EQUB &EA               \ Negative inkey value for "8" (volume up)
 EQUB &96               \ Negative inkey value for COPY (pause)
 EQUB &A6               \ Negative inkey value for DELETE (unpause)
 EQUB &CA               \ Negative inkey value for "U" (U-turn)

ELIF _C64_VERSION

 EQUB 5 << 3 + 1        \ Column 1, row 5 for "S" (pan left)
 EQUB 2 << 3 + 2        \ Column 2, row 2 for "D" (pan right)
 EQUB 2 << 3 + 5        \ Column 5, row 2 for "L" (pan up)
 EQUB 7 << 3 + 5        \ Column 5, row 7 for "," (pan down)
 EQUB 2 << 3 + 1        \ Column 1, row 2 for "A" (absorb)
 EQUB 6 << 3 + 7        \ Column 7, row 6 for "Q" (transfer)
 EQUB 1 << 3 + 2        \ Column 2, row 1 for "R" (create robot)
 EQUB 6 << 3 + 2        \ Column 2, row 6 for "T" (create tree)
 EQUB 4 << 3 + 3        \ Column 3, row 4 for "B" (create boulder)
 EQUB 5 << 3 + 3        \ Column 3, row 5 for "H" (hyperspace)
 EQUB 0 << 3 + 3        \ Column 3, row 0 for "7" (volume down)
 EQUB 3 << 3 + 3        \ Column 3, row 3 for "8" (volume up)
 EQUB 2 << 3 + 0        \ Column 0, row 2 for cursor left/right (pause)
 EQUB 7 << 3 + 0        \ Column 0, row 7 for cursor up/down (unpause)
 EQUB 6 << 3 + 3        \ Column 3, row 6 for "U" (U-turn)

ENDIF

