\ ******************************************************************************
\
\       Name: UpdateScreenOffset
\       Type: Subroutine
\   Category: Graphics
\    Summary: Update the screen and character offsets to implement a screen pan,
\             and move the sights along with the pan if required
\
\ ------------------------------------------------------------------------------
\
\ This routine performs the following sequential calculations on a pan:
\
\   * Pan right (so screen moves left):
\
\       xScreenOffset = (xScreenOffset + 1) mod 40
\       yScreenOffset = yScreenOffset
\
\       xCharacterOffset = (xScreenOffset + 39) mod 40
\       yCharacterOffset = yScreenOffset
\
\   * Pan left (so screen moves right):
\
\       xScreenOffset = (xScreenOffset - 1) mod 40
\       yScreenOffset = yScreenOffset
\
\       xCharacterOffset = xScreenOffset
\       yCharacterOffset = yScreenOffset
\
\   * Pan up (so screen moves down):
\
\       xScreenOffset = xScreenOffset
\       yScreenOffset = (yScreenOffset - 1) mod 25
\
\       xCharacterOffset = xScreenOffset
\       yCharacterOffset = yScreenOffset
\
\   * Pan down (so screen moves up):
\
\       xScreenOffset = xScreenOffset
\       yScreenOffset = (yScreenOffset + 1) mod 25
\
\       xCharacterOffset = xScreenOffset
\       yCharacterOffset = (yScreenOffset + 23) mod 25
\
\ The calculations are sequential, so here they are expressed in terms of before
\ and after values:
\
\   * Pan right (so screen moves left):
\
\       xScreenOffset' = (xScreenOffset + 1) mod 40
\       yScreenOffset' = yScreenOffset
\
\       xCharacterOffset' = (xScreenOffset + 40) mod 40
\       yCharacterOffset' = yScreenOffset
\
\   * Pan left (so screen moves right):
\
\       xScreenOffset' = (xScreenOffset - 1) mod 40
\       yScreenOffset' = yScreenOffset
\
\       xCharacterOffset' = (xScreenOffset - 1) mod 40
\       yCharacterOffset' = yScreenOffset
\
\   * Pan up (so screen moves down):
\
\       xScreenOffset' = xScreenOffset
\       yScreenOffset' = (yScreenOffset - 1) mod 25
\
\       xCharacterOffset' = xScreenOffset
\       yCharacterOffset' = (yScreenOffset - 1) mod 25
\
\   * Pan down (so screen moves up):
\
\       xScreenOffset' = xScreenOffset
\       yScreenOffset' = (yScreenOffset + 1) mod 25
\
\       xCharacterOffset' = xScreenOffset
\       yCharacterOffset' = (yScreenOffset + 24) mod 25
\
\ ******************************************************************************

.UpdateScreenOffset

 LDY lastPanKeyPressed  \ Set Y to the direction of the last pan key that was
                        \ pressed (which may not still be held down)
                        \
                        \ So this contains the direction of any scrolling that
                        \ we still need to apply, as follows:
                        \
                        \   * 0 = pan right
                        \
                        \   * 1 = pan left
                        \
                        \   * 2 = pan up
                        \
                        \   * 3 = pan down
                        \
                        \ We use this as an index into various tables, to look
                        \ up the correct values for the direction in which we
                        \ want to scroll

 CPY #2                 \ If the panning direction in Y is up or down, jump to
 BCS soff5              \ soff5 to pan vertically

                        \ If we get here then Y is 0 or 1 and the panning
                        \ direction is right or left

 LDA xScreenOffset      \ Set A to xScreenOffset plus the Y-th entry from the
 CLC                    \ screenDelta table, which calculates the following:
 ADC screenDelta,Y      \
                        \   * Pan right (so screen moves left):
                        \     A = xScreenOffset + 1
                        \
                        \   * Pan left (so screen moves right):
                        \     A = xScreenOffset - 1

 BPL soff1              \ If the result is positive then skip the following two
                        \ instructions

 LDA #39                \ We just decremented A below zero, so set A = 39 to
                        \ keep A in the range 0 to 39 like this:
                        \
                        \   A = (xScreenOffset - 1) mod 40

 BNE soff2              \ Jump to soff2 to set this as the value of
                        \ xScreenOffset (this BNE is effectively a JMP as A is
                        \ never zero)

.soff1

 CMP #40                \ If A < 40 then A is in the range 0 to 39, so jump to
 BCC soff2              \ soff2 to set this as the value of xScreenOffset

 LDA #0                 \ We just incremented A past 39, so set A = 0 to use as
                        \ the new value of xScreenOffset, so A is kept in the
                        \ range 0 to 39 and we have this:
                        \
                        \   A = (xScreenOffset + 1) mod 40

.soff2

 STA xScreenOffset      \ Store the value of A in xScreenOffset, so we have the
                        \ following:
                        \
                        \   * Pan right (so screen moves left):
                        \     xScreenOffset = (xScreenOffset + 1) mod 40
                        \
                        \   * Pan left (so screen moves right):
                        \     xScreenOffset = (xScreenOffset - 1) mod 40

 CLC                    \ Set A to the new value of xScreenOffset plus the Y-th
 ADC characterDelta,Y   \ entry from the characterDelta table, which calculates
                        \ the following:
                        \
                        \   * Pan right (so screen moves left):
                        \     A = xScreenOffset + 39
                        \
                        \   * Pan left (so screen moves right):
                        \     A = xScreenOffset + 0

 CMP #40                \ If A < 40 then A is in the range 0 to 39, so jump to
 BCC soff3              \ soff3 to set this as the value of xCharacterOffset

 SBC #40                \ We just incremented A past 39, so set A = A - 40 to
                        \ keep A in the range 0 to 39 like this:
                        \
                        \   A = (xScreenOffset + 39) mod 40
                        \
                        \ The subtraction works because we passed through a BCC,
                        \ so we know the C flag is set

.soff3

 STA xCharacterOffset   \ Store the value of A in xCharacterOffset, so we have the
                        \ following:
                        \
                        \   * Pan right (so screen moves left):
                        \     xCharacterOffset = (xScreenOffset + 39) mod 40
                        \
                        \   * Pan left (so screen moves right):
                        \     xCharacterOffset = xScreenOffset

 LDA yScreenOffset      \ Set yCharacterOffset = yScreenOffset
 STA yCharacterOffset   \
                        \ So we have now updated both xCharacterOffset and
                        \ yCharacterOffset to the required values

 BIT sightsAreVisible   \ If bit 7 of sightsAreVisible is clear then the sights
 BPL soff4              \ are not being shown, so jump to soff4 to skip the
                        \ following

                        \ The sights are being shown so we must be scrolling the
                        \ screen because the sights are moving off the side of
                        \ the screen, so we move the sights along with the
                        \ scroll by updating the x-coordinate of sprite 0, which
                        \ contains the sights

 SEI                    \ Disable interrupts while we configure the VIC-II

 LDA VIC+&00            \ Update the nine-bit x-coordinate of sprite 0 (the
 CLC                    \ sights) in VIC registers &00 and &10 as follows:
 ADC sightsDeltaLo,Y    \
 STA VIC+&00            \   * Pan right (so screen moves left):
                        \     x = x + 8
                        \
                        \   * Pan left (so screen moves right):
                        \     x = x - 8
                        \
                        \ Starting with the low bytes

 LDA VIC+&10            \ And then the high bytes
 ADC sightsDeltaHi,Y
 STA VIC+&10

 CLI                    \ Enable interrupts again

 LDA xSights            \ Set xSightsSprite = xSights to undo any movement
 STA xSightsSprite      \ applied in the MoveSightsSideways routine that
                        \ triggered the scroll

.soff4

 JMP soff9              \ Jump to soff9 to decrement the scroll counter and
                        \ return from the sburoutine

.soff5

                        \ If we get here then Y is 2 or 3 and the panning
                        \ direction is up or down

 LDA yScreenOffset      \ Set A to yScreenOffset plus the Y-th entry from the
 CLC                    \ screenDelta table, which calculates the following:
 ADC screenDelta,Y      \
                        \   * Pan up (so screen moves down):
                        \     A = yScreenOffset - 1
                        \
                        \   * Pan down (so screen moves up):
                        \     A = yScreenOffset + 1

 BPL soff6              \ If the result is positive then skip the following two
                        \ instructions

 LDA #24                \ We just decremented A below zero, so set A = 24 to
                        \ keep A in the range 0 to 24 like this:
                        \
                        \   A = (yScreenOffset - 1) mod 25

 BNE soff7              \ Jump to soff7 to set this as the value of
                        \ yScreenOffset (this BNE is effectively a JMP as A is
                        \ never zero)

.soff6

 CMP #25                \ If A < 25 then A is in the range 0 to 24, so jump to
 BCC soff7              \ soff7 to set this as the value of yScreenOffset

 LDA #0                 \ We just incremented A past 24, so set A = 0 to use as
                        \ the new value of yScreenOffset, so A is kept in the
                        \ range 0 to 24 and we have this:
                        \
                        \   A = (yScreenOffset + 1) mod 25

.soff7

 STA yScreenOffset      \ Store the value of A in yScreenOffset, so we have the
                        \ following:
                        \
                        \   * Pan up (so screen moves down):
                        \     yScreenOffset = (yScreenOffset - 1) mod 25
                        \
                        \   * Pan down (so screen moves up):
                        \     yScreenOffset = (yScreenOffset + 1) mod 25

 CLC                    \ Set A to the new value of yScreenOffset plus the Y-th
 ADC characterDelta,Y   \ entry from the characterDelta table, which calculates
                        \ the following:
                        \
                        \   * Pan up (so screen moves down):
                        \     A = yScreenOffset + 0
                        \
                        \   * Pan down (so screen moves up):
                        \     A = yScreenOffset + 23

 CMP #25                \ If A < 25 then A is in the range 0 to 24, so jump to
 BCC soff8              \ soff8 to set this as the value of yCharacterOffset

 SBC #25                \ We just incremented A past 24, so set A = A - 25 to
                        \ keep A in the range 0 to 24 like this:
                        \
                        \   A = (xScreenOffset + 23) mod 25
                        \
                        \ The subtraction works because we passed through a BCC,
                        \ so we know the C flag is set

.soff8

 STA yCharacterOffset   \ Store the value of A in yCharacterOffset, so we have the
                        \ following:
                        \
                        \   * Pan up (so screen moves down):
                        \     yCharacterOffset = yScreenOffset
                        \
                        \   * Pan down (so screen moves up):
                        \     yCharacterOffset = (yScreenOffset + 23) mod 25

 LDA xScreenOffset      \ Set xCharacterOffset = xScreenOffset
 STA xCharacterOffset   \
                        \ So we have now updated both xCharacterOffset and
                        \ yCharacterOffset to the required values

 BIT sightsAreVisible   \ If bit 7 of sightsAreVisible is clear then the sights
 BPL soff9              \ are not being shown, so jump to soff9 to skip the
                        \ following

                        \ The sights are being shown so we must be scrolling the
                        \ screen because the sights are moving off the side of
                        \ the screen, so we move the sights along with the
                        \ scroll by updating the y-coordinate of sprite 0, which
                        \ contains the sights

 LDA VIC+&01            \ Update the y-coordinate of sprite 0 (the sights) in
 CLC                    \ VIC register &01 as follows:
 ADC sightsDeltaLo,Y    \
 STA VIC+&01            \   y = y + 8 (for pan up, scroll down, so this moves
                        \              the sights down by one character row)
                        \
                        \   y = y - 8 (for pan down, scroll up, so this moves
                        \              the sights up by one character row)

 LDA ySights            \ Set ySightsSprite = ySights to undo any movement
 STA ySightsSprite      \ applied in the MoveSightsUpDown routine that triggered
                        \ the scroll

.soff9

 DEC scrollCounter      \ Decrement the scroll counter, as we have just scrolled
                        \ the screen by one more step

 RTS                    \ Return from the subroutine

