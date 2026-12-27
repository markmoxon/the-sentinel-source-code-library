\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 2 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 4
\
\ ******************************************************************************

                        \ We now populate all five screen strips with character
                        \ numbers, starting with screen strip 4

 LDX #40                \ We skip the very first character row in screen memory
                        \ as that contains the energy icon and scanner row, so
                        \ set X to the offset of the first character on the
                        \ second row, to denote the row on which we start
                        \
                        \ Throughout the following, X contains the offset within
                        \ the screen strip of the start of the row in character
                        \ memory that we are currently filling with numbers

 LDY panUpStartChar     \ Set Y to the character number that we use as the new
                        \ starting point if we are panning up, which is either
                        \ zero or the number we stored in the previous call to
                        \ this routine (this value is only used if we are
                        \ panning up, otherwise it is ignored)

 NOP                    \ These two instructions don't appear to have any
 NOP                    \ effect, so perhaps they're left over from debugging

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char2

 BCC char7              \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char3 (pan right, scroll left)
                        \
                        \   * BCC char4 (pan left, scroll right)
                        \
                        \   * BCC char5 (pan down, scroll up)
                        \
                        \   * BCC char6 (pan up, scroll down)
                        \
                        \ Each of these destinations sets A to the character
                        \ number that we need to place at the start of the row
                        \ we are filling, i.e. the row that starts at offset X
                        \ within the screen strip
                        \
                        \ The character number currently at the start of the row
                        \ is in location screenStrip4 + X, so the following code
                        \ sets A to the number that we want to change the start
                        \ of the row to in order to scroll the screen in the
                        \ correct direction, and char7 then stores this number
                        \ at the start of the row and fills the rest of the row
                        \ with ascending numbers, jumping back to the start of
                        \ the count at the ADC#-39 instruction that we modified
                        \ above
                        \
                        \ The original value of BCC char7 is never used
                        \
                        \ We only ever get here when the C flag is clear, so
                        \ this instruction is effectively a JMP

.char3

                        \ The instruction at char2 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip4+1,X   \ We are panning right so we need to move the character
                        \ numbers in character memory to the left, which we
                        \ do by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number at
                        \ offset X + 1, which is the number to the right of the
                        \ character number at the start of row
                        \
                        \ So set A to the character number at offset X + 1 for
                        \ us to use in char7 below

 JMP char7              \ Jump to char7 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char4

                        \ The instruction at char2 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip4+39,X  \ We are panning left so we need to move the character
                        \ numbers in character memory to the right, which we
                        \ do by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number at
                        \ offset X + 39, which is the number at the end of row
                        \ (as we scroll the number line so that it wraps around
                        \ on itself)
                        \
                        \ So set A to the character number at offset X + 39 for
                        \ us to use in char7 below

 JMP char7              \ Jump to char7 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char5

                        \ The instruction at char2 branches here when we are
                        \ panning down with the screen scrolling up

 LDA screenStrip4+40,X  \ We are panning down so we need to move the character
                        \ numbers in character memory up by a row, which we do
                        \ by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number at
                        \ offset X + 40, which is the number in the line below
                        \ the character number at the start of row
                        \
                        \ So set A to the character number at offset X + 40 for
                        \ us to use in char7 below

 JMP char7              \ Jump to char7 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char6

                        \ The instruction at char2 branches here when we are
                        \ panning up with the screen scrolling down

 TYA                    \ We are panning up so we need to move the character
                        \ numbers in character memory down by a row, which we do
                        \ by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number in Y,
                        \ which is the number in the line above the character
                        \ number at the start of row (and which we set in the
                        \ previous call to the routine)
                        \
                        \ So set A to the character number in Y for us to use in
                        \ char7 below

 LDY screenStrip4,X     \ Set Y to the character number we are about to replace,
                        \ which will contain the number we can use for the value
                        \ of the "character above" in the next screen strip ???

.char7

 STA screenStrip4,X     \ Set the X-th character number to the new number for
                        \ this position in the character row, which we just set
                        \ depending on the scroll direction

.char8

 ADC #1                 \ We now fill the rest of the character row with
 STA screenStrip4+1,X   \ ascending character numbers, jumping back to the start
 ADC #1                 \ of the sequence when we reach the ADC #-39 instruction
 STA screenStrip4+2,X   \ that we modified above
 ADC #1
 STA screenStrip4+3,X
 ADC #1
 STA screenStrip4+4,X
 ADC #1
 STA screenStrip4+5,X
 ADC #1
 STA screenStrip4+6,X
 ADC #1
 STA screenStrip4+7,X
 ADC #1
 STA screenStrip4+8,X
 ADC #1
 STA screenStrip4+9,X
 ADC #1
 STA screenStrip4+10,X
 ADC #1
 STA screenStrip4+11,X
 ADC #1
 STA screenStrip4+12,X
 ADC #1
 STA screenStrip4+13,X
 ADC #1
 STA screenStrip4+14,X
 ADC #1
 STA screenStrip4+15,X
 ADC #1
 STA screenStrip4+16,X
 ADC #1
 STA screenStrip4+17,X
 ADC #1
 STA screenStrip4+18,X
 ADC #1
 STA screenStrip4+19,X
 ADC #1
 STA screenStrip4+20,X
 ADC #1
 STA screenStrip4+21,X
 ADC #1
 STA screenStrip4+22,X
 ADC #1
 STA screenStrip4+23,X
 ADC #1
 STA screenStrip4+24,X
 ADC #1
 STA screenStrip4+25,X
 ADC #1
 STA screenStrip4+26,X
 ADC #1
 STA screenStrip4+27,X
 ADC #1
 STA screenStrip4+28,X
 ADC #1
 STA screenStrip4+29,X
 ADC #1
 STA screenStrip4+30,X
 ADC #1
 STA screenStrip4+31,X
 ADC #1
 STA screenStrip4+32,X
 ADC #1
 STA screenStrip4+33,X
 ADC #1
 STA screenStrip4+34,X
 ADC #1
 STA screenStrip4+35,X
 ADC #1
 STA screenStrip4+36,X
 ADC #1
 STA screenStrip4+37,X
 ADC #1
 STA screenStrip4+38,X
 ADC #1
 STA screenStrip4+39,X

 TXA                    \ Set X = X + 40
 CLC                    \
 ADC #40                \ So X is now the offset within the screen strip of the
 TAX                    \ next character row

 CPX #200               \ If X >= 200 then jump to char9 to move on to the next
 BCS char9              \ screen strip, as we have finished filling this one

 JMP char2              \ Otherwise loop back to char2 to populate the next row
                        \ of this screen strip with ascending character numbers

