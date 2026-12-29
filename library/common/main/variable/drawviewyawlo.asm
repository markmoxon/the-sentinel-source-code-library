\ ******************************************************************************
\
\       Name: drawViewYawLo
\       Type: Variable
\   Category: Drawing the landscape
\    Summary: Storage for the yaw angles of tiles and object points for drawing
\             the current landscape view (low bytes)
\  Deep dive: Pitch and yaw angles
\             The drawing tables
\
\ ------------------------------------------------------------------------------
\
\ Tile angles are stored in the first 64 bytes (in two sets of 32 bytes), and
\ object point angles are stored in the last 32 bytes, from offset 64 onwards.
\
\ ******************************************************************************

.drawViewYawLo

 EQUB &3B, &C1, &48, &D6, &5A, &DD, &69, &EB    \ These values are workspace
 EQUB &6B, &F3, &71, &EE, &73, &ED, &67, &E7    \ noise left over from the
 EQUB &5E, &D3, &50, &C3, &35, &AE, &1D, &8A    \ assembly process
 EQUB &FF, &6A, &D5, &44, &AC, &12, &77, &E2
 EQUB &1D, &A4, &2B, &B0, &35, &B8, &3B, &BC
 EQUB &46, &C6, &44, &C2, &3E, &B9, &32, &AB
 EQUB &2B, &A1, &16, &8A, &FC, &6E, &DE, &4C
 EQUB &C1, &2D, &98, &02, &6A, &D1, &37, &9B
 EQUB &71, &02, &30, &95, &D2, &6D, &30, &95
 EQUB &4E, &2D, &58, &84, &E0, &1D, &65, &49
 EQUB &9B, &B7, &EC, &2A, &F8, &8D, &CD, &49
 EQUB &47, &53, &33, &A5, &E2, &65, &10, &10

