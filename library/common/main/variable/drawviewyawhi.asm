\ ******************************************************************************
\
\       Name: drawViewYawHi
\       Type: Variable
\   Category: Drawing the landscape
\    Summary: Storage for the yaw angles of tiles and object points for drawing
\             the current landscape view (high bytes)
\  Deep dive: Pitch and yaw angles
\             The drawing tables
\
\ ------------------------------------------------------------------------------
\
\ Tile angles are stored in the first 64 bytes (in two sets of 32 bytes), and
\ object point angles are stored in the last 32 bytes, from offset 64 onwards.
\
\ ******************************************************************************

.drawViewYawHi

IF _BBC_VERSION

 EQUB &01, &01, &02, &02, &03, &03, &04, &04    \ These values are workspace
 EQUB &05, &05, &06, &06, &07, &07, &08, &08    \ noise left over from the
 EQUB &09, &09, &0A, &0A, &0B, &0B, &0C, &0C    \ assembly process
 EQUB &0C, &0D, &0D, &0E, &0E, &0F, &0F, &0F
 EQUB &01, &01, &02, &02, &03, &03, &04, &04
 EQUB &05, &05, &06, &06, &07, &07, &08, &08
 EQUB &09, &09, &0A, &0A, &0A, &0B, &0B, &0C
 EQUB &0C, &0D, &0D, &0E, &0E, &0E, &0F, &0F
 EQUB &0D, &0D, &0D, &0D, &0D, &0D, &0D, &0D
 EQUB &14, &15, &14, &12, &12, &13, &12, &11
 EQUB &11, &12, &11, &11, &10, &13, &11, &11
 EQUB &12, &11, &12, &11, &11, &12, &FF, &FF

ELIF _C64_VERSION

 EQUB &92, &20, &DA, &A1, &F0, &02, &10, &0C    \ These values are workspace
 EQUB &00, &16, &4C, &6F, &67, &20, &72, &61    \ noise left over from the
 EQUB &6E, &67, &65, &00, &20, &53, &A4, &A0    \ assembly process
 EQUB &80, &84, &3B, &84, &3E, &C8, &84, &3D    \
 EQUB &A6, &30, &F0, &06, &A5, &31, &C9, &B5    \ They actually contain part of
 EQUB &90, &02, &E8, &88, &8A, &48, &84, &30    \ the BBC Micro BASIC II ROM,
 EQUB &20, &05, &A5, &A9, &7B, &20, &87, &A3    \ from address &A800 to &A85F
 EQUB &A9, &73, &A0, &A8, &20, &97, &A8, &20
 EQUB &E9, &A7, &20, &56, &A6, &20, &56, &A6
 EQUB &20, &00, &A5, &20, &85, &A3, &68, &38
 EQUB &E9, &81, &20, &ED, &A2, &A9, &6E, &85
 EQUB &4B, &A9, &A8, &85, &4C, &20, &56, &A6

ENDIF

