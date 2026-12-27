\ ******************************************************************************
\
\       Name: ShowBufferRow
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Update the player's scrolling landscape view by copying an 8-pixel
\             high character row from the screen buffer into character memory
\
\ ------------------------------------------------------------------------------
\
\ Copies a row of screen buffer bitmap data, with the start of the row in the
\ screen buffer going into offset (xCharacterOffset, yCharacterOffset) of the
\ character set.
\
\ The row wraps around at the right edge of character memory so the start of
\ the row is from:
\
\  (xCharacterOffset, yCharacterOffset) to (39, yCharacterOffset)
\
\ and it then wraps around to go from:
\
\  (0, yCharacterOffset) to (xCharacterOffset - 1, yCharacterOffset) ???
\
\ ******************************************************************************

.ShowBufferRow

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
                        \ So X is the number of the row that we want to copy
                        \ from the screen buffer to character memory
                        \
                        \ We use this an index into the rowToCharAddrLo and
                        \ rowsToDuplicate tables to ensure we copy the bitmap
                        \ data into the row with offset yCharacterOffset within
                        \ the character set

 LDY #0                 \ Set Y = 0 so the calls to CopyToCharacters and
                        \ CopyTo2Characters start by copying from fromAddr(1 0)
                        \ (as these routines copy from fromAddr(1 0) + Y)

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

 LDA rowsToDuplicate,X  \ Set A to the value from the rowsToDuplicate table for
                        \ character row X

 BNE drow2              \ If A is non-zero then we need to duplicate this row in
                        \ the character set to enable a smooth switch between
                        \ character sets at the raster interrupt, so jump to
                        \ drow2 to copy the bitmap data into two places in the
                        \ character set

 LDA #40                \ Set X = 40 - xCharacterOffset
 SEC                    \
 SBC xCharacterOffset   \ So X is the number of characters on the row from the
 TAX                    \ origin at (xCharacterOffset, yCharacterOffset) to the
                        \ end of the character line

 JSR CopyToCharacters   \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in
                        \ toAddr(1 0), starting from the offset in Y

 LDX xCharacterOffset   \ Set X = xCharacterOffset
                        \
                        \ So X is the number of characters on the row from the
                        \ start of the character line to the origin at
                        \ (xCharacterOffset, yCharacterOffset)

 BEQ drow1              \ If X = 0 then we already copied an entire line as
                        \ there is no horizontal scroll, so jump to drow1 to
                        \ return from the subroutine

 LDA toAddr             \ Set toAddr(1 0) = toAddr(1 0) - 320
 SEC                    \
 SBC #&40               \ So we move the address back to the start of the
 STA toAddr             \ character line (as 40 characters of eight bytes each
 LDA toAddr+1           \ is 320 bytes)
 SBC #&01
 STA toAddr+1

 JSR CopyToCharacters   \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in
                        \ toAddr(1 0), starting from the offset in Y

.drow1

 RTS                    \ Return from the subroutine

.drow2

 STA duplicateOffset    \ Store the non-zero offset from the rowsToDuplicate
                        \ table in duplicateOffset, so we can use it as the high
                        \ byte of the offset to add to get the address of the
                        \ duplicate character definitions

 CLC                    \ Set toAddr2(1 0) = toAddr(1 0) + (duplicateOffset 0)
 ADC toAddr+1           \
 STA toAddr2+1          \ So toAddr2(1 0) points to the address of the duplicate
 LDA toAddr             \ set of characters
 STA toAddr2

 LDA #40                \ Set X = 40 - xCharacterOffset
 SEC                    \
 SBC xCharacterOffset   \ So X is the number of characters on the row from the
 TAX                    \ origin at (xCharacterOffset, yCharacterOffset) to the
                        \ end of the character line

 JSR CopyTo2Characters  \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in both
                        \ toAddr(1 0) and toAddr2(1 0), starting from the offset
                        \ in Y

 LDX xCharacterOffset   \ Set X = xCharacterOffset
                        \
                        \ So X is the number of characters on the row from the
                        \ start of the character line to the origin at
                        \ (xCharacterOffset, yCharacterOffset)

 BEQ drow3              \ If X = 0 then we already copied an entire line as
                        \ there is no horizontal scroll, so jump to drow3 to
                        \ return from the subroutine

 LDA toAddr             \ Set toAddr(1 0) = toAddr(1 0) - 320
 SEC                    \
 SBC #&40               \ So we move the address back to the start of the
 STA toAddr             \ character line (as 40 characters of eight bytes each
 STA toAddr2            \ is 320 bytes)
 LDA toAddr+1
 SBC #&01
 STA toAddr+1

 CLC                    \ Set toAddr2(1 0) = toAddr(1 0) + (duplicateOffset 0)
 ADC duplicateOffset    \
 STA toAddr2+1          \ So toAddr2(1 0) points to the address of the duplicate
                        \ set of characters

 JSR CopyTo2Characters  \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in both
                        \ toAddr(1 0) and toAddr2(1 0), starting from the offset
                        \ in Y

.drow3

 RTS                    \ Return from the subroutine

