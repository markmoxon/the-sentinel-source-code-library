\ ******************************************************************************
\
\       Name: ResetGameScreen
\       Type: Subroutine
\   Category: Graphics
\    Summary: Reset the characters in screen memory for the main game screen by
\             filling screen memory at &7C00 with ascending character numbers
\
\ ******************************************************************************

.ResetGameScreen

 LDA #4                 \ Set T = 4, to use as a counter for filling four pages
 STA T                  \ of screen memory with character numbers

 LDA #&00               \ Set P(1 0) = &7C00, to use as the address of the first
 STA P                  \ page to fill
 LDA #&7C
 STA P+1

                        \ We now set the character numbers in screen memory to
                        \ the offset within the page, so each page gets filled
                        \ with 0, 1, 2, 3, 4, ... 236, 237, 238, 239
                        \
                        \ The remainder of each page is left alone

.setc1

 LDY #0                 \ Set Y to use as the offset into each page

.setc2

 TYA                    \ Set A to the offset in Y

 STA (P),Y              \ Set the Y-th character within P(1 0) to the offset

 INY                    \ Increment the offset

 CPY #240               \ Loop back until we have filled the first 240 bytes of
 BNE setc2              \ the page at P(1 0) with ascending character numbers

 LDA P                  \ Set P(1 0) = P(1 0) + 240
 CLC
 ADC #&F0
 STA P
 LDA P+1
 ADC #0
 STA P+1

 DEC T                  \ Decrement the page counter in T

 BNE setc1              \ Loop back until we have filled the first 240 bytes of
                        \ all four pages at &7C00, &7D00, &7E00 and &7E00

                        \ We now fill &7FC0 to &7FE7 with 40, 41... 78, 79
                        \ ???

 LDX #40                \ Set X to use as the character number to store

.setc3

 TXA                    \ Set A to the character number in X

 STA &7FC0-40,X         \ Set the next byte within &7FC0 to the character number

 INX                    \ Increment the character number

 CPX #80                \ Loop back until we have stored all 40 character
 BNE setc3              \ numbers

 LDA #0                 \ Set &7FE8 = 0 ???
 STA prevStartCharacter

 RTS                    \ Return from the subroutine

