\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 3 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 3
\
\ ******************************************************************************

.char9

                        \ We now move on to populating screen strip 3 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char10

 BCC char15             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char11 (pan right, scroll left)
                        \
                        \   * BCC char12 (pan left, scroll right)
                        \
                        \   * BCC char13 (pan down, scroll up)
                        \
                        \   * BCC char14 (pan up, scroll down)

.char11

                        \ The instruction at char10 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip3+1,X   \ Set A to the character number to the right of offset X

 JMP char15             \ Jump to char15 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char12

                        \ The instruction at char10 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip3+39,X  \ Set A to the character number at the end of the row

 JMP char15             \ Jump to char15 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char13

                        \ The instruction at char10 branches here when we are
                        \ panning down with the screen scrolling up

 LDA screenStrip3+40,X  \ Set A to the character number from the row below

 JMP char15             \ Jump to char15 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char14

                        \ The instruction at char10 branches here when we are
                        \ panning up with the screen scrolling down

 TYA                    \ Set A to the "character above" number that we set
                        \ when filling the previous strip

 LDY screenStrip3,X     \ Set Y to the character number we are about to replace,
                        \ which will contain the number we can use for the value
                        \ of the "character above" in the next screen strip

.char15

 STA screenStrip3,X     \ Set the X-th character number to the new number for
                        \ this position in the character row, which we just set
                        \ depending on the scroll direction

.char16

 ADC #1                 \ We now fill the rest of the character row with
 STA screenStrip3+1,X   \ ascending character numbers, jumping back to the start
 ADC #1                 \ of the sequence when we reach the ADC #-39 instruction
 STA screenStrip3+2,X   \ that we modified above
 ADC #1
 STA screenStrip3+3,X
 ADC #1
 STA screenStrip3+4,X
 ADC #1
 STA screenStrip3+5,X
 ADC #1
 STA screenStrip3+6,X
 ADC #1
 STA screenStrip3+7,X
 ADC #1
 STA screenStrip3+8,X
 ADC #1
 STA screenStrip3+9,X
 ADC #1
 STA screenStrip3+10,X
 ADC #1
 STA screenStrip3+11,X
 ADC #1
 STA screenStrip3+12,X
 ADC #1
 STA screenStrip3+13,X
 ADC #1
 STA screenStrip3+14,X
 ADC #1
 STA screenStrip3+15,X
 ADC #1
 STA screenStrip3+16,X
 ADC #1
 STA screenStrip3+17,X
 ADC #1
 STA screenStrip3+18,X
 ADC #1
 STA screenStrip3+19,X
 ADC #1
 STA screenStrip3+20,X
 ADC #1
 STA screenStrip3+21,X
 ADC #1
 STA screenStrip3+22,X
 ADC #1
 STA screenStrip3+23,X
 ADC #1
 STA screenStrip3+24,X
 ADC #1
 STA screenStrip3+25,X
 ADC #1
 STA screenStrip3+26,X
 ADC #1
 STA screenStrip3+27,X
 ADC #1
 STA screenStrip3+28,X
 ADC #1
 STA screenStrip3+29,X
 ADC #1
 STA screenStrip3+30,X
 ADC #1
 STA screenStrip3+31,X
 ADC #1
 STA screenStrip3+32,X
 ADC #1
 STA screenStrip3+33,X
 ADC #1
 STA screenStrip3+34,X
 ADC #1
 STA screenStrip3+35,X
 ADC #1
 STA screenStrip3+36,X
 ADC #1
 STA screenStrip3+37,X
 ADC #1
 STA screenStrip3+38,X
 ADC #1
 STA screenStrip3+39,X

 TXA                    \ Set X = X + 40
 CLC                    \
 ADC #40                \ So X is now the offset within the screen strip of the
 TAX                    \ next character row

 CPX #200               \ If X >= 200 then jump to part 4 to move on to the next
 BCS char17             \ screen strip, as we have finished filling this one

 JMP char10             \ Otherwise loop back to char10 to populate the next row
                        \ of this screen strip with ascending character numbers

