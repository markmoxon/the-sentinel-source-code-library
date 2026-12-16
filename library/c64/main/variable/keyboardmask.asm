\ ******************************************************************************
\
\       Name: keyboardMask
\       Type: Variable
\   Category: Keyboard
\    Summary: A lookup table to convert a keyboard matrix column or row number
\             into a byte with the corresponding bit set
\
\ ******************************************************************************

.keyboardMask

 EQUB %00000001
 EQUB %00000010
 EQUB %00000100
 EQUB %00001000
 EQUB %00010000
 EQUB %00100000
 EQUB %01000000
 EQUB %10000000

