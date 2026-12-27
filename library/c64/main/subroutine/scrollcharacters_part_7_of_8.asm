\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 7 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 0
\
\ ******************************************************************************

.char33

                        \ We now move on to populating screen strip 0 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char34

 BCC char39             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char35 (pan right, scroll left)
                        \
                        \   * BCC char36 (pan left, scroll right)
                        \
                        \   * BCC char37 (pan down, scroll up)
                        \
                        \   * BCC char38 (pan up, scroll down)

.char35

                        \ The instruction at char34 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip0+1,X   \ Set A to the character number to the right of offset X

 JMP char39             \ Jump to char39 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char36

                        \ The instruction at char34 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip0+39,X  \ Set A to the character number at the end of the row

 JMP char39             \ Jump to char39 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char37

                        \ The instruction at char34 branches here when we are
                        \ panning down with the screen scrolling up

 LDA screenStrip0+40,X  \ Set A to the character number from the row below

 JMP char39             \ Jump to char39 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char38

                        \ The instruction at char34 branches here when we are
                        \ panning up with the screen scrolling down

 TYA                    \ Set A to the "character above" number that we set
                        \ when filling the previous strip

 LDY screenStrip0,X     \ Set Y to the character number we are about to replace,
                        \ which will contain the number we can use for the value
                        \ of the "character above" in the next screen strip

.char39

 STA screenStrip0,X     \ Set the X-th character number to the new number for
                        \ this position in the character row, which we just set
                        \ depending on the scroll direction

.char40

 ADC #1                 \ We now fill the rest of the character row with
 STA screenStrip0+1,X   \ ascending character numbers, jumping back to the start
 ADC #1                 \ of the sequence when we reach the ADC #-39 instruction
 STA screenStrip0+2,X   \ that we modified above
 ADC #1
 STA screenStrip0+3,X
 ADC #1
 STA screenStrip0+4,X
 ADC #1
 STA screenStrip0+5,X
 ADC #1
 STA screenStrip0+6,X
 ADC #1
 STA screenStrip0+7,X
 ADC #1
 STA screenStrip0+8,X
 ADC #1
 STA screenStrip0+9,X
 ADC #1
 STA screenStrip0+10,X
 ADC #1
 STA screenStrip0+11,X
 ADC #1
 STA screenStrip0+12,X
 ADC #1
 STA screenStrip0+13,X
 ADC #1
 STA screenStrip0+14,X
 ADC #1
 STA screenStrip0+15,X
 ADC #1
 STA screenStrip0+16,X
 ADC #1
 STA screenStrip0+17,X
 ADC #1
 STA screenStrip0+18,X
 ADC #1
 STA screenStrip0+19,X
 ADC #1
 STA screenStrip0+20,X
 ADC #1
 STA screenStrip0+21,X
 ADC #1
 STA screenStrip0+22,X
 ADC #1
 STA screenStrip0+23,X
 ADC #1
 STA screenStrip0+24,X
 ADC #1
 STA screenStrip0+25,X
 ADC #1
 STA screenStrip0+26,X
 ADC #1
 STA screenStrip0+27,X
 ADC #1
 STA screenStrip0+28,X
 ADC #1
 STA screenStrip0+29,X
 ADC #1
 STA screenStrip0+30,X
 ADC #1
 STA screenStrip0+31,X
 ADC #1
 STA screenStrip0+32,X
 ADC #1
 STA screenStrip0+33,X
 ADC #1
 STA screenStrip0+34,X
 ADC #1
 STA screenStrip0+35,X
 ADC #1
 STA screenStrip0+36,X
 ADC #1
 STA screenStrip0+37,X
 ADC #1
 STA screenStrip0+38,X
 ADC #1
 STA screenStrip0+39,X

 TXA                    \ Set X = X + 40
 CLC                    \
 ADC #40                \ So X is now the offset within the screen strip of the
 TAX                    \ next character row

 CPX #200               \ If X >= 200 then jump to part 8 to move on to the next
 BCS char41             \ screen strip, as we have finished filling this one

 JMP char34             \ Otherwise loop back to char34 to populate the next row
                        \ of this screen strip with ascending character numbers

