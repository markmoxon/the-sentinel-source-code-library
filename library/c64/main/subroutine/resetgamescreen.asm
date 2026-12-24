\ ******************************************************************************
\
\       Name: ResetGameScreen
\       Type: Subroutine
\   Category: Graphics
\    Summary: Reset the characters in screen memory for the main game screen by
\             filling all the screen strips with ascending character numbers
\
\ ******************************************************************************

.ResetGameScreen

 LDA #4                 \ Set T = 4, to use as a counter for filling screen
 STA T                  \ memory with four sets of ascending character numbers,
                        \ with each set running from 0 to 329

 LDA #LO(screenStrip4)  \ Set P(1 0) = HI(screenStrip4), which is the start
 STA P                  \ address of screen memory
 LDA #HI(screenStrip4)
 STA P+1

                        \ We now set each block of 240 character numbers in
                        \ screen memory to the following:
                        \
                        \   0, 1, 2, 3, 4, ... 236, 237, 238, 239

.setc1

 LDY #0                 \ Set Y to use as the character number to insert into
                        \ screen memory, which iterates from 0 to 239

.setc2

 TYA                    \ Set A to the character number in Y

 STA (P),Y              \ Set the Y-th character within P(1 0) to the character
                        \ number

 INY                    \ Increment the character number

 CPY #240               \ Loop back until we have filled the 240 bytes of memory
 BNE setc2              \ at P(1 0) with ascending character numbers

 LDA P                  \ Set P(1 0) = P(1 0) + 240
 CLC                    \
 ADC #LO(240)           \ So P(1 0) points to the next block of 240 bytes in
 STA P                  \ screen memory
 LDA P+1
 ADC #HI(240)
 STA P+1

 DEC T                  \ Decrement the block counter in T

 BNE setc1              \ Loop back until we have filled 240 bytes of four
                        \ blocks, so that's a total of 960 bytes
                        \
                        \ Screen memory contains 1000 bytes, so now we fill the
                        \ last 40 bytes with 40, 41... 78, 79 to complete the
                        \ process
                        \
                        \ We just filled four blocks of 240 bytes, starting at
                        \ screenStrip4, so the last 40 bytes are at this
                        \ address:
                        \
                        \   screenStrip4 + (4 * 240)
                        \
                        \ So that's what we use 

 LDX #40                \ Set X to use as the character number to insert into
                        \ screen memory, which iterates from 40 to 79

.setc3

 TXA                    \ Set A to the character number in X

 STA screenStrip4 + 4*240 - 40,X    \ Set the X-th byte of the last 40 bytes
                                    \ with the character number

 INX                    \ Increment the character number

 CPX #80                \ Loop back until we have stored all 40 character
 BNE setc3              \ numbers and finished filling all 1000

 LDA #0                 \ Set panUpStartChar = 0 so that starting with the
 STA panUpStartChar     \ default screen and panning up will scroll the
                        \ character at the screen offset from character 40 to
                        \ character 0
                        \
                        \ The top row of the screen is reserved for the energy
                        \ icon and scanner row, so the offset starts at the left
                        \ end of the second row, which contains character number
                        \ 40, and the number of the character just up from that
                        \ position is 0, so that's the value we give to
                        \ panUpStartChar when resetting the screen

 RTS                    \ Return from the subroutine

