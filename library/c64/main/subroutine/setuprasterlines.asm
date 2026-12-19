\ ******************************************************************************
\
\       Name: SetupRasterLines
\       Type: Subroutine
\   Category: Graphics
\    Summary: Populate the rasterLines table with the raster interrupt lines
\             for switching between the five character sets
\
\ ------------------------------------------------------------------------------
\
\ This routine populates the rasterLines table.
\
\ The rasterLines table contains a set of five raster line numbers. These raster
\ lines define the points at the interrupt handler switches to the next
\ character set.
\
\ The line numbers in the rasterLines table are recalculated every time the
\ screen scrolls.
\
\ ******************************************************************************

.SetupRasterLines

 LDX #0                 \ We calculate the raster lines for switching between
                        \ five character sets,so set a counter in X which we
                        \ will iterate through 0, 4, 3, 2 and 1

 LDA yScreenOffset      \ Set A = 253 - (yScreenOffset * 8)
 ASL A                  \
 ASL A                  \ So A contains raster line 253, but with the correct
 ASL A                  \ amount of vertical scrolling applied
 EOR #&FF               \
 SEC                    \ Specifically, this gives us the raster line where we
 ADC #253               \ we switch to the next set after character set 0 (i.e.
                        \ to character set 4)
                        \
                        \ The amount of scrolling determines whether we need to
                        \ subtract 200 from A to get within the visible range
                        \ of 51 to 250, which gets done in the loop we are about
                        \ to join
                        \
                        \ If there is no scrolling then yScreenOffset is zero
                        \ and A is 253, which gets subtracted to 53 in the loop
                        \ and stored as the raster line for switching out of
                        \ character set 0 (used at the bottom of the unscrolled
                        \ screen) and into character set 4 (used at the top of
                        \ the unscrolled screen)

 JMP strp3              \ Jump into the main loop at strp3 to start the
                        \ calculation from raster line A and character set X = 0,
                        \ with X iterating through 0, 4, 3, 2 and 1

.strp1

 BPL strp2              \ If X is positive then skip the following instruction,
                        \ as X is one of 3, 2, 1 (as we jumped here with a BNE)

 LDX #4                 \ If we get here then we decremented X from 0 to 1, so
                        \ set X = 4 so X iterates through 0, 4, 3, 2 and 1

.strp2

 CLC                    \ Set A = A + 40
 ADC #40                \
                        \ So we move the raster line down by a screen strip (as
                        \ each screen strip is five charater rows or 40 raster
                        \ lines tall)

 BCS strp4              \ If the addition overflowed then the raster line in A
                        \ just went past the bottom of the screen, so jump to
                        \ strp4 to subtract 200 to move us back up the screen
                        \ by the screen height

.strp3

                        \ This is the entry point for the loop, in which we do
                        \ the following:
                        \
                        \   * Check whether the raster line in A has moved
                        \     outside the visible range 51 to 250, and if it has
                        \     then add or subtract 200 to roll it back around
                        \     and into the visible range again
                        \
                        \   * Store A in the rasterLines table
                        \
                        \   * Jump up to strp1 to add 40 to the raster line in A
                        \     to move it down a strip
                        \
                        \   * Repeat this process until we have done all five
                        \     raster lines
                        \
                        \ This creates a sequence of raster lines that start at
                        \ the end of strip 0 and work down the screen i

 CMP #251               \ If A < 251 then the raster line in A is within the
 BCC strp5              \ visible screen (which goes from raster line 51 to 250
                        \ inclusive on a PAL screen), so jump to strp5

                        \ If we get here then A >= 251 and the raster line in A
                        \ is off the bottom of the visible screen

.strp4

                        \ If we get here then we have either moved past the
                        \ bottom of the screen or we are after raster line 251,
                        \ so we need to subtract 200 to move us back up the
                        \ screen by the screen height

 SBC #200               \ Set A = A - 200
                        \
                        \ So the raster line is on-screen again
                        \
                        \ The subtraction works because we only ever get here
                        \ when the C flag is set

.strp5

 CMP #51                \ If A >= 51 then the raster line in A is within the
 BCS strp6              \ visible screen (which goes from raster line 51 to 250
                        \ inclusive on a PAL screen), so jump to strp6

                        \ If we get here then A < 51 and the raster line in A
                        \ is before the beginning of the visible screen, so we
                        \ need to add 200 to move us back down the screen by
                        \ the screen height

 ADC #200               \ Set A = A + 200
                        \
                        \ So the raster line is on-screen again
                        \
                        \ The addition works because we only ever get here
                        \ when the C flag is clear

.strp6

 STA rasterLines,X      \ Store the raster line in A in rasterLines as this is
                        \ the raster line where we need to switch to character
                        \ set X

 CMP #91                \ If A < 91 then X is the number of the first character
 BCS strp7              \ set at we use for the top of the screen, so store this
 STX firstCharacterSet  \ in firstCharacterSet

.strp7

 DEX                    \ Decrement the screen strip counter in X

 BNE strp1              \ Loop back to strp1 so X iterates through 0, 4, 3, 2
                        \ and 1

                        \ We now configure the first raster interrupt, which is
                        \ the first character set we make as the raster works
                        \ down the screen

 LDX firstCharacterSet  \ Set characterSet to the number of the first character
 STX characterSet       \ set to be used for drawing the top part of the screen

 LDA rasterLines,X      \ Set VIC register &12 to the X-th entry from the table
 STA VIC+&12            \ at rasterLines, which contains the raster line where
                        \ we switch out of character set X and into the next one

 LDA VIC+&11            \ Clear bit 7 of VIC register &11 to set the raster
 AND #%01111111         \ interrupt to be generated at the scan line we just set
 STA VIC+&11            \ in VIC register &12, so this will fire when we need to
                        \ switch out of character set X and into the next one

 LDA vicCharacterSet,X  \ Set VIC register &18 to the X-th entry from the table
 STA VIC+&18            \ at vicCharacterSet, to switch the screen display to
                        \ character set X

 TXA                    \ Set A = X + 2
 CLC                    \
 ADC #2                 \ X contains the number of the first character set
                        \ change at the top of the screen, and the raster line
                        \ numbers ascend as we move up the screen, so X + 1 is
                        \ the number of the last character set change on-screen,
                        \ and X + 2 is the number of the raster line for the
                        \ penultimate character set change

 CMP #5                 \ If A < 5 then skip the following instruction
 BCC strp8

 SBC #5                 \ Set A = A - 5
                        \
                        \ This ensures that A is in the range 0 to 4 by setting
                        \ A = A mod 5, so it's a valid raster line number
                        \
                        \ The subtraction works because we know the C flag is
                        \ set

.strp8

 STA doGameInterrupts   \ Store the value of A in doGameInterrupts, so we only
                        \ run the game-related parts of the interrupt handler
                        \ once on each frame (and specifically when the raster
                        \ reaches the penultimate character set change)

 RTS                    \ Return from the subroutine

