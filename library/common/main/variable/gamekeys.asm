\ ******************************************************************************
\
\       Name: gameKeys
\       Type: Variable
\   Category: Keyboard
IF _BBC_VERSION
\    Summary: Negative inkey values for the game keys
ELIF _C64_VERSION
\    Summary: Key values for the game keys ???
ENDIF
\  Deep dive: The key logger
\
IF _BBC_VERSION
\ ------------------------------------------------------------------------------
\
\ For a full list of negative inkey values, see Appendix C of the "Advanced User
\ Guide for the BBC Micro" by Bray, Dickens and Holmes.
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

 EQUB &29               \ Key value for "S" (pan left)
 EQUB &12               \ Key value for "D" (pan right)
 EQUB &15               \ Key value for "L" (pan up)
 EQUB &3D               \ Key value for "," (pan down)
 EQUB &11               \ Key value for "A" (absorb)
 EQUB &37               \ Key value for "Q" (transfer)
 EQUB &0A               \ Key value for "R" (create robot)
 EQUB &32               \ Key value for "T" (create tree)
 EQUB &23               \ Key value for "B" (create boulder)
 EQUB &2B               \ Key value for "H" (hyperspace)
 EQUB &03               \ Key value for "7" (volume down)
 EQUB &1B               \ Key value for "8" (volume up)
 EQUB &10               \ Key value for COPY (pause)
 EQUB &38               \ Key value for DELETE (unpause)
 EQUB &33               \ Key value for "U" (U-turn)

ENDIF

