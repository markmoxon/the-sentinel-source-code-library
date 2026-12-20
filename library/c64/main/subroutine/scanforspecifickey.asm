\ ******************************************************************************
\
\       Name: ScanForSpecificKey
\       Type: Subroutine
\   Category: Keyboard
\    Summary: Scan the keyboard for a specific key press
\
\ ------------------------------------------------------------------------------
\
\ The Commodore 64 keyboard matrix is exposed to our code via port A on the CIA1
\ interface chip, through the memory-mapped locations CIA1 registers &00 and
\ &01. To read a key, you first set the column to scan by writing to CIA1
\ register &00, and the details of any key that is bring pressed in that column
\ are returned in CIA1 register &01.
\
\ The keyboard matrix layout can be seen at https://sta.c64.org/cbm64kbdlay.html
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   X                   The number of the key to scan for, taken from the
\                       gameKeys table, which contains key numbers in this
\                       format:
\
\                         * Bits 0-2 = column number on the keyboard matrix
\
\                         * Bits 3-5 = row number on the keyboard matrix
\                       
\ ------------------------------------------------------------------------------
\
\ Returns:
\
\   X                   The result of the scan:
\
\                         * 0 if the key is not being pressed
\
\                         * &FF if the key is being pressed
\
\   N flag              The N flag is set if the key is being pressed (so a BMI
\                       branch will be taken)
\
\ ******************************************************************************

.ScanForSpecificKey

 SEI                    \ Disable interrupts while we scan the keyboard

 LDA #%11111111         \ Set all eight bits in the CIA1 port A data direction
 STA CIA1+&02           \ register in CIA1 register &02 so that all eight bits
                        \ in port A can be read and written

 LDA #%00000000         \ Clear all eight bits in the CIA1 port B data direction
 STA CIA1+&03           \ register in CIA1 register &03 so that all eight bits
                        \ in port B are read-only

                        \ We can check whether anything is being pressed in a
                        \ particular column in the keyboard matrix by clearing
                        \ the corresponding bit in CIA1 register &00

 TXA                    \ Set Y to bits 0-2 of the key number in X, which
 AND #%00000111         \ contain the column number of the key within the
 TAY                    \ keyboard matrix

 LDA keyboardMask,Y     \ Use the lookup table at keyboardMask to convert the
                        \ column numbers into a byte with the corresponding bit
                        \ set (so column 0 sets bit 0, column 1 sets bit 1 and
                        \ so on)

 EOR #%11111111         \ We scan a particular column in the keyboard matrix by
                        \ clearing the corresponding bit in CIA1 register &00,
                        \ so we invert the byte in A to set all bits apart from
                        \ the column bit

 STA CIA1+&00           \ Set CIA1 register &00 so we scan the specified column
                        \ in the keyboard matrix

                        \ We now fetch the results of the column scan in CIA1
                        \ register &01, and check whether a key is being pressed
                        \ in the relevant row for the key we are checking, in
                        \ which case the corresponding bit in the result will be
                        \ clear

 TXA                    \ Set Y to bits 3-5 of the key number in X, which
 LSR A                  \ contain the row number of the key within the keyboard
 LSR A                  \ matrix (bits 6 and 7 of the key number are always
 LSR A                  \ clear
 TAY

 LDX #0                 \ Set X = 0 to return from the subroutine if the key is
                        \ not being pressed

 LDA CIA1+&01           \ Read CIA register &01 to see whether any keys are
                        \ being pressed in the column we specified in CIA1
                        \ register &00

 EOR #%11111111         \ CIA1 register &01 will return a clear bit if a key is
                        \ being pressed, so this flips A around to contain a set
                        \ bit for a key press

 AND keyboardMask,Y     \ Use the lookup table at keyboardMask to fetch a byte
                        \ with a set bit in the keyboard row given in Y, and
                        \ AND it with the flipped result from CIA1 register &01
                        \
                        \ If a key is being pressed in the correct row for the
                        \ key we are checking, then A will have that bit set and
                        \ so will the byte we fetched from keyboardMask, so the
                        \ result will be non-zero
                        \
                        \ If a key is not being pressed in the correct row for
                        \ the key we are checking, then A will not have that bit
                        \ set and the result of the AND will be zero

 BEQ skey1              \ If the result is zero, then the key is not being
                        \ pressed, so skip the following instruction to return
                        \ X = 0 from the subroutine

 DEX                    \ The key is being pressed, so decrement X to &FF to
                        \ return X = &FF from the subroutine

.skey1

 CLI                    \ Enable interrupts again

 RTS                    \ Return from the subroutine

