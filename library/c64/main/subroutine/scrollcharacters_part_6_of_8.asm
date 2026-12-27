\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 6 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 1
\
\ ******************************************************************************

.char25

                        \ We now move on to populating screen strip 1 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char26

 BCC char31             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char27 (pan right, scroll left)
                        \
                        \   * BCC char28 (pan left, scroll right)
                        \
                        \   * BCC char29 (pan down, scroll up)
                        \
                        \   * BCC char30 (pan up, scroll down)

.char27

                        \ The instruction at char26 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip1+1,X   \ Set A to the character number to the right of offset X

 JMP char31             \ Jump to char31 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char28

                        \ The instruction at char26 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip1+39,X  \ Set A to the character number at the end of the row

 JMP char31             \ Jump to char31 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char29

                        \ The instruction at char26 branches here when we are
                        \ panning down with the screen scrolling up

 LDA screenStrip1+40,X  \ Set A to the character number from the row below

 JMP char31             \ Jump to char31 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char30

                        \ The instruction at char26 branches here when we are
                        \ panning up with the screen scrolling down

 TYA                    \ Set A to the "character above" number that we set
                        \ when filling the previous strip

 LDY screenStrip1,X     \ Set Y to the character number we are about to replace,
                        \ which will contain the number we can use for the value
                        \ of the "character above" in the next screen strip

.char31

 STA screenStrip1,X     \ Set the X-th character number to the new number for
                        \ this position in the character row, which we just set
                        \ depending on the scroll direction

.char32

 ADC #1                 \ We now fill the rest of the character row with
 STA screenStrip1+1,X   \ ascending character numbers, jumping back to the start
 ADC #1                 \ of the sequence when we reach the ADC #-39 instruction
 STA screenStrip1+2,X   \ that we modified above
 ADC #1
 STA screenStrip1+3,X
 ADC #1
 STA screenStrip1+4,X
 ADC #1
 STA screenStrip1+5,X
 ADC #1
 STA screenStrip1+6,X
 ADC #1
 STA screenStrip1+7,X
 ADC #1
 STA screenStrip1+8,X
 ADC #1
 STA screenStrip1+9,X
 ADC #1
 STA screenStrip1+10,X
 ADC #1
 STA screenStrip1+11,X
 ADC #1
 STA screenStrip1+12,X
 ADC #1
 STA screenStrip1+13,X
 ADC #1
 STA screenStrip1+14,X
 ADC #1
 STA screenStrip1+15,X
 ADC #1
 STA screenStrip1+16,X
 ADC #1
 STA screenStrip1+17,X
 ADC #1
 STA screenStrip1+18,X
 ADC #1
 STA screenStrip1+19,X
 ADC #1
 STA screenStrip1+20,X
 ADC #1
 STA screenStrip1+21,X
 ADC #1
 STA screenStrip1+22,X
 ADC #1
 STA screenStrip1+23,X
 ADC #1
 STA screenStrip1+24,X
 ADC #1
 STA screenStrip1+25,X
 ADC #1
 STA screenStrip1+26,X
 ADC #1
 STA screenStrip1+27,X
 ADC #1
 STA screenStrip1+28,X
 ADC #1
 STA screenStrip1+29,X
 ADC #1
 STA screenStrip1+30,X
 ADC #1
 STA screenStrip1+31,X
 ADC #1
 STA screenStrip1+32,X
 ADC #1
 STA screenStrip1+33,X
 ADC #1
 STA screenStrip1+34,X
 ADC #1
 STA screenStrip1+35,X
 ADC #1
 STA screenStrip1+36,X
 ADC #1
 STA screenStrip1+37,X
 ADC #1
 STA screenStrip1+38,X
 ADC #1
 STA screenStrip1+39,X

 TXA                    \ Set X = X + 40
 CLC                    \
 ADC #40                \ So X is now the offset within the screen strip of the
 TAX                    \ next character row

 CPX #200               \ If X >= 200 then jump to part 7 to move on to the next
 BCS char33             \ screen strip, as we have finished filling this one

 JMP char26             \ Otherwise loop back to char26 to populate the next row
                        \ of this screen strip with ascending character numbers

