\ ******************************************************************************
\
\       Name: rowToCharAddrHi
\       Type: Variable
\   Category: Graphics
\    Summary: A table to convert a screen buffer character row number into the
\             address of that row within the character sets (low byte)
\
\ ******************************************************************************

.rowToCharAddrHi

 EQUB HI(characterSet4 + 40*8 * 1)
 EQUB HI(characterSet4 + 40*8 * 2)
 EQUB HI(characterSet4 + 40*8 * 3)
 EQUB HI(characterSet4 + 40*8 * 4)
 EQUB HI(characterSet4 + 40*8 * 5)
 EQUB HI(characterSet3)
 EQUB HI(characterSet3 + 40*8 * 1)
 EQUB HI(characterSet3 + 40*8 * 2)
 EQUB HI(characterSet3 + 40*8 * 3)
 EQUB HI(characterSet3 + 40*8 * 4)
 EQUB HI(characterSet2 + 40*8 * 5)
 EQUB HI(characterSet2)
 EQUB HI(characterSet2 + 40*8 * 1)
 EQUB HI(characterSet2 + 40*8 * 2)
 EQUB HI(characterSet2 + 40*8 * 3)
 EQUB HI(characterSet1 + 40*8 * 4)
 EQUB HI(characterSet1 + 40*8 * 5)
 EQUB HI(characterSet1)
 EQUB HI(characterSet1 + 40*8 * 1)
 EQUB HI(characterSet1 + 40*8 * 2)
 EQUB HI(characterSet0 + 40*8 * 3)
 EQUB HI(characterSet0 + 40*8 * 4)
 EQUB HI(characterSet0 + 40*8 * 5)
 EQUB HI(characterSet0 + 40*8 * 1)
 EQUB HI(characterSet4)

