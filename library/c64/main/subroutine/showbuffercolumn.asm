\ ******************************************************************************
\
\       Name: ShowBufferColumn
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Update the player's scrolling landscape view by copying a 4-pixel
\             wide column from the screen buffer into the character set
\
\ ------------------------------------------------------------------------------
\
\ Copies a column of screen buffer bitmap data, with the top of the column in
\ the screen buffer going into offset (xCharacterOffset, yCharacterOffset) of
\ the character set.
\
\ The column wraps around at the bottom of character memory so the top of the
\ column is from:
\
\  (xCharacterOffset, yCharacterOffset) to (xCharacterOffset, 24)
\
\ and it then wraps around to go from:
\
\  (xCharacterOffset, 0) to (xCharacterOffset, yCharacterOffset - 1) ???
\
\ ******************************************************************************

.ShowBufferColumn

 LDA xCharacterOffset   \ Set xByteOffset(1 0) = xCharacterOffset * 8
 ASL A                  \
 ASL A                  \ This converts the offset in yCharacterOffset from
 ASL A                  \ character blocks into bytes (as each character block
 STA xByteOffset        \ contains eight bytes)
 LDA #0
 ROL A
 STA xByteOffset+1

 LDX yCharacterOffset   \ Set X = yCharacterOffset
                        \
                        \ So X is the number of the first row in character
                        \ memory where we copy bitmap data from the top of the
                        \ column in the screen buffer
                        \
                        \ We use this an index into the rowToCharAddrLo and
                        \ rowsToDuplicate tables to ensure we copy the bitmap
                        \ data into the row with offset yCharacterOffset within
                        \ the character set
                        \
                        \ We increment X as we copy each character row, and set
                        \ it back to 0 when it reaches the end, so X iterates
                        \ through the following:
                        \
                        \   yCharacterOffset to 24
                        \
                        \ and then:
                        \
                        \   0 to yCharacterOffset - 1
                        \
                        \ as we work through the 24 rows to copy

 LDA #24                \ The landscape view contains 24 character rows, so set
 STA rowCounter         \ a row counter in rowCounter to iterate through each
                        \ row from 24 down to 1

.dcol1

 LDA rowToCharAddrLo,X  \ Set toAddr(1 0) = rowToCharAddr(Hi Lo)
 CLC                    \                                     + xByteOffset(1 0)
 ADC xByteOffset        \
 STA toAddr             \ Where rowToCharAddr(Hi Lo) is the address of the row
 LDA rowToCharAddrHi,X  \ with the character sets that corresponds to the screen
 ADC xByteOffset+1      \ buffer character row in X
 STA toAddr+1           \
                        \ So this gives us the address of the character within
                        \ the character set that corresponds to the offset given
                        \ by (xCharacterOffset, yCharacterOffset)

 JSR CopyToCharacter    \ Copy the eight-byte character block from the screen
                        \ bitmap in fromAddr(1 0) into the character definition
                        \ in toAddr(1 0)

 LDA rowsToDuplicate,X  \ Set A to the value from the rowsToDuplicate table for
                        \ character row X

 BEQ dcol2              \ If A is zero then we do not need to duplicate this row
                        \ in the character set, so jump to dcol2 to skip the
                        \ extra copy

                        \ A is non-zero so we need to duplicate this row in the
                        \ character set to enable a smooth switch between
                        \ character sets at the raster interrupt, so we now copy
                        \ the bitmap data into a second character definition in
                        \ the character set, at offset (A 0) from the first

 CLC                    \ Add A to the high byte of toAddr(1 0), so this does
 ADC toAddr+1           \ the followins:
 STA toAddr+1           \
                        \   toAddr(1 0) = toAddr(1 0) + (A 0)

 JSR CopyToCharacter    \ Copy the eight-byte character block from the screen
                        \ bitmap in fromAddr(1 0) into the character definition
                        \ in toAddr(1 0)

 LDA toAddr+1           \ We now revert toAddr(1 0) to its previous value by
 SEC                    \ subtracting (A 0)
 SBC rowsToDuplicate,X
 STA toAddr+1

.dcol2

 LDA fromAddr           \ Set fromAddr(1 0) = fromAddr(1 0) + 320
 CLC                    \
 ADC #&40               \ This moves down a character row in the screen buffer
 STA fromAddr           \ (as 40 characters of eight bytes each is 320 bytes)
 LDA fromAddr+1
 ADC #&01
 STA fromAddr+1

 INX                    \ Increment the character row in X

 CPX #25                \ If we just incremented X to 25, set X = 0 to jump up
 BCC dcol3              \ to the top of the column in character memory
 LDX #0

.dcol3

 DEC rowCounter         \ Decrement the row counter

 BNE dcol1              \ Loop back until we have copied all 24 rows

 RTS                    \ Return from the subroutine

