\ ******************************************************************************
\
\       Name: rowToCharAddrLo
\       Type: Variable
\   Category: Graphics
\    Summary: A table to convert a screen buffer character row number into the
\             address of that row within the character sets (low byte)
\
\ ******************************************************************************

.rowToCharAddrLo

 EQUB LO(characterSet4 + 40*8 * 1)
 EQUB LO(characterSet4 + 40*8 * 2)
 EQUB LO(characterSet4 + 40*8 * 3)
 EQUB LO(characterSet4 + 40*8 * 4)
 EQUB LO(characterSet4 + 40*8 * 5)
 EQUB LO(characterSet3)
 EQUB LO(characterSet3 + 40*8 * 1)
 EQUB LO(characterSet3 + 40*8 * 2)
 EQUB LO(characterSet3 + 40*8 * 3)
 EQUB LO(characterSet3 + 40*8 * 4)
 EQUB LO(characterSet2 + 40*8 * 5)
 EQUB LO(characterSet2)
 EQUB LO(characterSet2 + 40*8 * 1)
 EQUB LO(characterSet2 + 40*8 * 2)
 EQUB LO(characterSet2 + 40*8 * 3)
 EQUB LO(characterSet1 + 40*8 * 4)
 EQUB LO(characterSet1 + 40*8 * 5)
 EQUB LO(characterSet1)
 EQUB LO(characterSet1 + 40*8 * 1)
 EQUB LO(characterSet1 + 40*8 * 2)
 EQUB LO(characterSet0 + 40*8 * 3)
 EQUB LO(characterSet0 + 40*8 * 4)
 EQUB LO(characterSet0 + 40*8 * 5)
 EQUB LO(characterSet0 + 40*8 * 1)
 EQUB LO(characterSet4)

