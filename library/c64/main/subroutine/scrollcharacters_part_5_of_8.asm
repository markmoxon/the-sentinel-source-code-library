\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 5 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 2
\
\ ******************************************************************************

                        \ We now move on to populating screen strip 2 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char18

 BCC char23             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char19 (pan right, scroll left)
                        \
                        \   * BCC char20 (pan left, scroll right)
                        \
                        \   * BCC char21 (pan down, scroll up)
                        \
                        \   * BCC char22 (pan up, scroll down)

.char19

                        \ The instruction at char18 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip2+1,X   \ Set A to the character number to the right of offset X

 JMP char23             \ Jump to char23 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char20

                        \ The instruction at char18 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip2+39,X  \ Set A to the character number at the end of the row

 JMP char23             \ Jump to char23 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char21

                        \ The instruction at char18 branches here when we are
                        \ panning down with the screen scrolling up

 LDA screenStrip2+40,X  \ Set A to the character number from the row below

 JMP char23             \ Jump to char23 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char22

                        \ The instruction at char18 branches here when we are
                        \ panning up with the screen scrolling down

 TYA                    \ Set A to the "character above" number that we set
                        \ when filling the previous strip

 LDY screenStrip2,X     \ Set Y to the character number we are about to replace,
                        \ which will contain the number we can use for the value
                        \ of the "character above" in the next screen strip

.char23

 STA screenStrip2,X     \ Set the X-th character number to the new number for
                        \ this position in the character row, which we just set
                        \ depending on the scroll direction

.char24

 ADC #1                 \ We now fill the rest of the character row with
 STA screenStrip2+1,X   \ ascending character numbers, jumping back to the start
 ADC #1                 \ of the sequence when we reach the ADC #-39 instruction
 STA screenStrip2+2,X   \ that we modified above
 ADC #1
 STA screenStrip2+3,X
 ADC #1
 STA screenStrip2+4,X
 ADC #1
 STA screenStrip2+5,X
 ADC #1
 STA screenStrip2+6,X
 ADC #1
 STA screenStrip2+7,X
 ADC #1
 STA screenStrip2+8,X
 ADC #1
 STA screenStrip2+9,X
 ADC #1
 STA screenStrip2+10,X
 ADC #1
 STA screenStrip2+11,X
 ADC #1
 STA screenStrip2+12,X
 ADC #1
 STA screenStrip2+13,X
 ADC #1
 STA screenStrip2+14,X
 ADC #1
 STA screenStrip2+15,X
 ADC #1
 STA screenStrip2+16,X
 ADC #1
 STA screenStrip2+17,X
 ADC #1
 STA screenStrip2+18,X
 ADC #1
 STA screenStrip2+19,X
 ADC #1
 STA screenStrip2+20,X
 ADC #1
 STA screenStrip2+21,X
 ADC #1
 STA screenStrip2+22,X
 ADC #1
 STA screenStrip2+23,X
 ADC #1
 STA screenStrip2+24,X
 ADC #1
 STA screenStrip2+25,X
 ADC #1
 STA screenStrip2+26,X
 ADC #1
 STA screenStrip2+27,X
 ADC #1
 STA screenStrip2+28,X
 ADC #1
 STA screenStrip2+29,X
 ADC #1
 STA screenStrip2+30,X
 ADC #1
 STA screenStrip2+31,X
 ADC #1
 STA screenStrip2+32,X
 ADC #1
 STA screenStrip2+33,X
 ADC #1
 STA screenStrip2+34,X
 ADC #1
 STA screenStrip2+35,X
 ADC #1
 STA screenStrip2+36,X
 ADC #1
 STA screenStrip2+37,X
 ADC #1
 STA screenStrip2+38,X
 ADC #1
 STA screenStrip2+39,X

 TXA                    \ Set X = X + 40
 CLC                    \
 ADC #40                \ So X is now the offset within the screen strip of the
 TAX                    \ next character row

 CPX #200               \ If X >= 200 then jump to part 6 to move on to the next
 BCS char25             \ screen strip, as we have finished filling this one

 JMP char18             \ Otherwise loop back to char18 to populate the next row
                        \ of this screen strip with ascending character numbers

