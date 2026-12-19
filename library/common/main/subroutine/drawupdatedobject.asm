\ ******************************************************************************
\
\       Name: DrawUpdatedObject
\       Type: Subroutine
\   Category: Drawing 3D objects
\    Summary: Draw an updated 3D object on-screen, optionally with a dithered
\             effect, and with or without the surrounding landscape
\  Deep dive: Dithering to the screen
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   currentObject       The number of the object to update on-screen
\
\   viewingObject       The number of the object that's viewing the object that
\                       we are updating
\
\   drawLandscape       Configure whether to draw the landscape behind the
\                       object:
\
\                         * Bit 7 clear = draw the landscape behind the object
\                                         as well as the object
\
\                         * Bit 7 set = just draw the object, and configure the
\                                       interrupt handler to draw random black
\                                       dots on the screen if the Sentinel has
\                                       won the game
\
\   ditherObjectSights  Configure how the update is drawn onto the screen:
\
\                         * Bit 6 set = dither the updated object onto the
\                                       screen
\
\                         * Bit 7 set = remove the sights from the screen
\                                       before drawing the object
\
\   screenBackground    The screen background to use when drawing the object:
\
\                         * 0 = fill with alternating colour 0/1 (blue/black)
\                               pixel rows, for the sky during gameplay
\
\                         * 3 = fill with solid colour 1 (black) and draw 240
\                               randomly positioned stars on the background,
\                               for the game over screen
\
\ ******************************************************************************

.updo1

 LDA #%00000000         \ Clear bits 6 and 7 of ditherObjectSights so the next
 STA ditherObjectSights \ call to DrawUpdatedObject will, by default, draw the
                        \ object straight onto the screen without a dithered
                        \ effect, and will not remove the sights first

 STA drawLandscape      \ Clear bit 7 of drawLandscape so the next call to
                        \ DrawUpdatedObject will, by default, draw the landscape
                        \ behind the object

 STA doNotDitherObject  \ Clear bit 7 of doNotDitherObject to enable objects to
                        \ be updated on the screen with a dithered effect

 RTS                    \ Return from the subroutine

.DrawUpdatedObject

 JSR GetObjVisibility   \ Calculate whether any part of the current object is
                        \ visible on-screen and set the C flag as follows:
                        \
                        \   * Clear = at least some of the object is visible
                        \             on-screen
                        \
                        \   * Set = the object is not visible on-screen
                        \
                        \ If the object is visible, also set the following:
                        \
                        \   * bufferColumns = the number of character columns
                        \     in the screen buffer that the object spans (capped
                        \     to a maximum value of 20)
                        \
                        \   * objYawOffset = the yaw offset of the left edge of
                        \     the object from the left edge of the screen, in
                        \     character columns

 BCS updo1              \ If the C flag is set then the object is not visible
                        \ on-screen, so jump to updo1 to reset the various
                        \ dither-related variables and return from the
                        \ subroutine as there is nothing to update on the screen

 LDA #25                \ Set ditherOuterLoop = 25, so the dithered effect in
 STA ditherOuterLoop    \ the DitherScreenBuffer routine implements 25 outer
                        \ loops, where each inner loop dithers 255 pixels to the
                        \ screen

IF _BBC_VERSION

 LDA ditherObjectSights \ If bit 7 of ditherObjectSights is clear then we are
 BPL updo3              \ not configured to remove the sights before updating
                        \ the object on-screen, so jump to updo3 to skip the
                        \ following

ELIF _C64_VERSION

 LDA ditherObjectSights \ If bit 7 of ditherObjectSights is clear then we are
 BPL updo2              \ not configured to remove the sights before updating
                        \ the object on-screen, so jump to updo2 to skip the
                        \ following

ENDIF

 SEI                    \ Disable interrupts to ensure that the screen doesn't
                        \ scroll while we are removing the sights, as that could
                        \ corrupt the screen

 JSR RemoveSights       \ Bit 7 of ditherObjectSights is set, so we need to
                        \ remove the sights from the screen before we update the
                        \ object on-screen, so call the RemoveSights routine

 CLI                    \ Re-enable interrupts

IF _C64_VERSION

.updo2

 LDA #25                \ Set A = 25 to pass to FillScreen, so we fill the
                        \ screen buffer (as opposed to screen memory)

 LDY #24                \ Set Y = 24 to pass to FillScreen, so we fill 24
                        \ character rows of the screen buffer

 LDX objYawWidthStore   \ Set X = objYawWidthStore to pass to FillScreen, so we
                        \ fill objYawWidthStore character columns in the screen
                        \ buffer ???

 JSR FillScreen         \ Call FillScreen to fill the screen buffer with the
                        \ background specified in screenBackground
                        \
                        \ If we are updating an object as part of the gameplay,
                        \ then screenBackground variable will have been zeroed
                        \ in DrawTitleView before the gameplay starts, so this
                        \ call to FillScreen will fill the buffer with
                        \ alternating colour 0/1 (blue/black) pixel rows, for
                        \ the sky
                        \
                        \ If we are drawing an object on the game over screen
                        \ then screenBackground will be 3 and the background
                        \ will be a black screen with stars

 LDA #0                 \ Set overflowBuffer to zero so we start by drawing the
 STA overflowBuffer     \ object in the column buffer and only switch to the
                        \ overflow buffer if the object is too wide to fit into
                        \ the column buffer

ENDIF

.updo3

 LDX viewingObject      \ Set X to the viewing object

 LDA objYawOffset       \ Set yawAdjustment(Hi Lo) = (objYawOffset 0) / 2
 STA yawAdjustmentHi    \
 LDA #0                 \ This converts the yaw offset in objYawOffset from
 LSR yawAdjustmentHi    \ character columns into a yaw angle and stores the
 ROR A                  \ result in yawAdjustment(Hi Lo)
 STA yawAdjustmentLo    \
                        \ The custom screen mode 5 used by the game is 40
                        \ character columns wide, and the screen is 20 yaw
                        \ angles wide in terms of the game's coordinate system
                        \
                        \ So we can simply halve the character column count in
                        \ objYawOffset to convert it into a yaw angle

IF _BBC_VERSION

 LDA yawAdjustmentHi    \ Add yawAdjustmentHi to the yaw angle for the viewing
 ADC objectYawAngle,X   \ object, so the viewing object is now looking directly
 STA objectYawAngle,X   \ at the left edge of the object, so when we draw the
                        \ object, we will draw it into the screen buffer with
                        \ the object aligned with the left edge of the buffer
                        \
                        \ The addition works because the ROR instruction clears
                        \ the C flag, as A is zero before the rotation

ELIF _C64_VERSION

 LDA objectYawAngle,X   \ Set A to the yaw angle for the viewing object

 STA objYawAngleStore   \ Store the yaw angle in objYawAngleStore so we can
                        \ retrieve it

 ADC yawAdjustmentHi    \ Add yawAdjustmentHi to the yaw angle for the viewing
 STA objectYawAngle,X   \ object, so the viewing object is now looking directly
                        \ at the left edge of the object, so when we draw the
                        \ object, we will draw it into the screen buffer with
                        \ the object aligned with the left edge of the buffer
                        \
                        \ The addition works because the ROR instruction clears
                        \ the C flag, as A is zero before the rotation

ENDIF

 LDY #0                 \ Zero lastPanKeyPressed so that when we draw the screen
 STY lastPanKeyPressed  \ buffer onto the screen below, we draw the buffer onto
                        \ the screen in columns, working from left to right, in
                        \ the same way as for a pan to the right (which is what
                        \ a zero value of lastPanKeyPressed usually represents)

 LDA bufferColumns      \ Set up the screen buffer so it will hold an object
 JSR ConfigureObjBuffer \ with the number of character columns that the object
                        \ spans, as calculated by the call to GetObjVisibility
                        \ above
                        \
                        \ The object might be too wide to fit into the screen
                        \ buffer (as we configure it as a column buffer to make
                        \ sure the entire visible part of the object fits into
                        \ the buffer height-wise), but this ensures that the
                        \ buffer contains as much of the visible part of the
                        \ object as possible

IF _BBC_VERSION

 LDA #25                \ Set A = 25 to pass to FillScreen, so we fill the
                        \ screen buffer (as opposed to screen memory)

 LDY #24                \ Set Y = 24 to pass to FillScreen, so we fill 24
                        \ character rows of the screen buffer

 LDX bufferColumns      \ Set X = bufferColumns to pass to FillScreen, so we
                        \ fill bufferColumns character columns in the screen
                        \ buffer

 JSR FillScreen         \ Call FillScreen to fill the screen buffer with the
                        \ background specified in screenBackground
                        \
                        \ If we are updating an object as part of the gameplay,
                        \ then screenBackground variable will have been zeroed
                        \ in DrawTitleView before the gameplay starts, so this
                        \ call to FillScreen will fill the buffer with
                        \ alternating colour 0/1 (blue/black) pixel rows, for
                        \ the sky
                        \
                        \ If we are drawing an object on the game over screen
                        \ then screenBackground will be 3 and the background
                        \ will be a black screen with stars

ELIF _C64_VERSION

 LDA overflowBuffer     \ If overflowBuffer is zero then we are not drawing an
 BEQ updo4              \ object that it too wide to fit in the left row buffer,
                        \ so skip the following instruction

 STA screenBufferType   \ If we get here then overflowBuffer has been set to 3,
                        \ so set screenBufferType = 3 to denote that we are
                        \ drawing the overflow of the object from the column
                        \ buffer (as the object is too wide to fit into the 256
                        \ byte width of the column buffer)

.updo4

ENDIF

 BIT drawLandscape      \ If bit 7 of drawLandscape is clear then we need to
 BPL updo5              \ draw both the object and the surrounding landscape, so
                        \ jump to updo5 to do this

                        \ If bit 7 of drawLandscape is set then we are showing
                        \ the game over screen, so we just need to draw the
                        \ object on its own and without the surrounding
                        \ landscape

 LDY currentObject      \ Draw the current object into the screen buffer
 JSR DrawObject

 JMP updo6              \ Jump to updo6 to skip the following instruction and
                        \ move on to updating the screen

.updo5

 JSR DrawLandscapeView  \ Draw the object into the screen buffer, as part of the
                        \ landscape view

IF _BBC_VERSION

.updo6

                        \ By this point we have drawn the updated object into
                        \ the screen buffer, so we now need to copy the results
                        \ onto the screen

 LDY #0                 \ Set screenBufferAddr(1 0) to the address of the left
 JSR SetBufferAddress   \ column of the screen buffer

ENDIF

 LDX viewingObject      \ Set X to the viewing object

 LDA #0                 \ Set yawAdjustmentLo = 0 so when we draw the landscape
 STA yawAdjustmentLo    \ again, it doesn't include the yaw adjustment for
                        \ drawing this object

IF _BBC_VERSION

 SEC                    \ Subtract yawAdjustmentHi from the yaw angle for the
 LDA objectYawAngle,X   \ viewing, so the reverses the addition that we did
 SBC yawAdjustmentHi    \ above so the yaw angle of the viewing object is back
 STA objectYawAngle,X   \ to the value it has for the normal landscape view

                        \ We now calculate the screen address of the left edge
                        \ of the object in the landscape view, as that's where
                        \ we want to copy the contents of the screen buffer
                        \
                        \ The landscape view is at viewScreenAddr(1 0) in screen
                        \ memory, and the number of character columns between
                        \ the left edge of the screen and the left edge of the
                        \ object is in objYawOffset, so now we convert the
                        \ character columns into screen memory bytes and add
                        \ that to viewScreenAddr(1 0), and that gives us the
                        \ address in screen memory of the top-left corner of the
                        \ object's position on-screen

 LDA #0                 \ Set (U A) = objYawOffset
 STA U
 LDA objYawOffset

 ASL A                  \ Set (U A) = (U A) * 8
 ASL A                  \           = objYawOffset * 8
 ASL A                  \
 ROL U                  \ This converts the yaw offset in objYawOffset from
                        \ character columns into pixel bytes and stores the
                        \ result in (U A), as each character block contains
                        \ eight bytes
                        \
                        \ We don't have to ROL the first two shifts into U as
                        \ we know objYawOffset is less than 40, so the first two
                        \ ASLs will only ever shift zeroes into the C flag

 CLC                    \ Set (A objScreenAddr) = viewScreenAddr(1 0) + (U A)
 ADC viewScreenAddr
 STA objScreenAddr
 LDA viewScreenAddr+1
 ADC U

 CMP #&80               \ If the high byte in A >= &80 then the new address is
 BCC updo7              \ past the end of screen memory, so subtract &20 from
 SBC #&20               \ the high byte so the address wraps around within the
                        \ range of screen memory between &6000 and &8000

.updo7

 STA objScreenAddr+1    \ Store the high byte of the result, so we now have:
                        \
                        \   objScreenAddr(1 0) = viewScreenAddr(1 0) + (U A)
                        \
                        \ with the address wrapped around as required
                        \
                        \ So this gives us the address in screen memory of the
                        \ top-left corner of the object's position on-screen

ELIF _C64_VERSION

 LDA objYawAngleStore   \ ???
 STA objectYawAngle,X
 LDA objYawOffset
 CLC
 ADC bufferColumns
 STA objYawOffset
 LDA objYawWidth
 SEC
 SBC bufferColumns
 BEQ updo6
 STA objYawWidth
 STA bufferColumns

 LDA #3                 \ Set overflowBuffer to 3 so we draw the rest of the
 STA overflowBuffer     \ object in the overflow buffer ???

 JMP updo3

.updo6

                        \ By this point we have drawn the updated object into
                        \ the screen buffer, so we now need to copy the results
                        \ onto the screen

 LDY #0                 \ Set screenBufferAddr(1 0) to the address of the left
 JSR SetBufferAddress   \ column of the screen buffer

 LDA #2                 \ ???
 STA screenBufferType

 LDA objYawOffsetStore
 CLC
 ADC xScreenOffset
 CMP #&28
 BCC updo7
 SBC #&28

.updo7

 STA xCharacterOffset
 LDA yScreenOffset
 STA yCharacterOffset

ENDIF

 BIT ditherObjectSights \ If bit 6 of ditherObjectSights is clear then we do not
 BVC updo9              \ draw the object on-screen with a dithered effect, so
                        \ jump to updo9 to skip the following and move straight
                        \ on to drawing the whole object to the screen

 BIT sentinelHasWon     \ If bit 7 of sentinelHasWon is clear then the Sentinel
 BPL updo8              \ has not won the game, so skip the following to leave
                        \ ditherOuterLoop set to 25, which is the correct amount
                        \ of time to spend dithering when updating objects on
                        \ landscape during gameplay

 LDA #40                \ The Sentinel has won and we are therefore drawing the
 STA ditherOuterLoop    \ game over screen rather than updating an object in the
                        \ landscape, so set ditherOuterLoop = 40 to make the
                        \ dithered effect in the DitherScreenBuffer routine last
                        \ for 40 outer loops rather than 25, where each inner
                        \ loop dithers 255 pixels to the screen

.updo8

 JSR DitherScreenBuffer \ Dither the contents of the screen buffer onto the
                        \ screen
                        \
                        \ Note that this process does not update the entire
                        \ object on-screen, so we will need to do that at updo9
                        \ below once we have finished dithering

 LDA sentinelHasWon     \ If bit 7 of sentinelHasWon is set then the Sentinel
 BMI updo13             \ has won the game and we are therefore drawing the game
                        \ over screen and we don't want to draw the victorious
                        \ enemy completely, so jump to updo13 to skip the part
                        \ where the object is fully drawn on-screen

.updo9

                        \ By this point we have either finished dithering the
                        \ updated object onto the screen (if dithering was
                        \ configured), or dithering was not configured
                        \
                        \ In either case we now need to draw the whole object
                        \ onto the screen

 SEI                    \ Disable interrupts to ensure that the screen doesn't
                        \ scroll while we are removing the sights, as that could
                        \ corrupt the screen

 JSR RemoveSights       \ Remove the sights from the screen before we update the
                        \ object on-screen by calling the RemoveSights routine

 SEC                    \ Set bit 7 of doNotDrawSights so the DrawSights routine
 ROR doNotDrawSights    \ does not draw the sights on-screen going forward
                        \
                        \ This prevents the interrupt handler from drawing the
                        \ sights, in case it starts processing a sights-related
                        \ key press while we still are doing the updating

 CLI                    \ Re-enable interrupts

IF _BBC_VERSION

 LDA objScreenAddr      \ Set toAddr(1 0) to the address of the object in screen
 STA toAddr             \ memory which we put into objScreenAddr(1 0) above, so
 LDA objScreenAddr+1    \ we copy the screen contents from the screen buffer to
 STA toAddr+1           \ the correct place on-screen

 LDA bufferColumns      \ We are now going to loop through the character columns
 STA loopCounter        \ that we want to copy to the screen, so set a loop
                        \ counter to the number of columns in bufferColumns,
                        \ which we set to the column count for covering the
                        \ whole object (or as many as we can fit into the column
                        \ buffer, at least)

ELIF _C64_VERSION

 LDA objYawWidthStore   \ ???
 STA loopCounter

ENDIF

 JMP updo12             \ We are now ready to copy the configured number of
                        \ character columns from the screen buffer to the
                        \ screen, so jump into the following loop at updo12

.updo10

                        \ We have updated an on-screen character column, so now
                        \ we move to the next character column to the right

IF _BBC_VERSION

 LDA objScreenAddr      \ Set (A objScreenAddr) = objScreenAddr(1 0) + 8
 CLC                    \
 ADC #8                 \ and (A toAddr) = objScreenAddr(1 0) + 8
 STA objScreenAddr      \
 STA toAddr             \ So this moves both the from and to addresses to the
 LDA objScreenAddr+1    \ next character column along
 ADC #0

 CMP #&80               \ If the high byte in A >= &80 then the new address is
 BCC updo11             \ past the end of screen memory, so subtract &20 from
 SBC #&20               \ the high byte so the address wraps around within the
                        \ range of screen memory between &6000 and &8000

.updo11

 STA objScreenAddr+1    \ Store the high byte of the result, so we now have:
                        \
                        \   objScreenAddr(1 0) = objScreenAddr(1 0) + 8
                        \
                        \ with the address wrapped around as required

 STA toAddr+1           \ Store the high byte of the result, so we now have:
                        \
                        \   toAddr(1 0) = toAddr(1 0) + 8
                        \
                        \ with the address wrapped around as required

ELIF _C64_VERSION

 LDA xCharacterOffset   \ ???
 CLC
 ADC #1
 CMP #&28
 BCC updo11
 SBC #&28

.updo11

 STA xCharacterOffset   \ ???

ENDIF

.updo12

                        \ This is where we enter the screen-updating loop

 LDY lastPanKeyPressed  \ Set Y to the value of lastPanKeyPressed, which we set
                        \ to zero above
                        \
                        \ Zero is normally the value for when we are panning the
                        \ screen to the right, but we use it here because when
                        \ we pan to the right, we draw the screen buffer onto
                        \ the screen in columns, working from left to right, and
                        \ that's also what we want to do when updating the
                        \ object

 JSR ShowScreenBuffer   \ Update the player's scrolling landscape view by
                        \ copying the relevant parts of the screen buffer into
                        \ screen memory

 DEC loopCounter        \ Decrement the loop counter to move on to the next
                        \ character column in the updated object

 BNE updo10             \ Loop back to keep drawing character columns from the
                        \ screen buffer until we have drawn them all

.updo13

IF _BBC_VERSION

                        \ We now need to check whether we have updated the whole
                        \ object on-screen
                        \
                        \ The column buffer is 24 character rows tall and up to
                        \ 20 character columns wide, so if the on-screen object
                        \ wider than 20 character columns (i.e. wider than half
                        \ a screen width), then we can't fit the whole object
                        \ into the column buffer in one go, so we need to draw
                        \ it in two stages

 LDA objYawOffset       \ Set objYawOffset = objYawOffset + bufferColumns
 CLC                    \
 ADC bufferColumns      \ This sets the yaw offset to the character column to
 STA objYawOffset       \ the right of the on-screen block that we just drew
                        \ to update the object

 LDA objYawWidth        \ Set A = objYawWidth - bufferColumns
 SEC                    \
 SBC bufferColumns      \ We just drew bufferColumns character columns of the
                        \ object and objYawWidth contains the full width of the
                        \ on-screen object in character columns, so A now
                        \ contains the number of character columns that we still
                        \ have to draw

 BEQ updo14             \ If A = 0 then we have drawn the whole object, so jump
                        \ to updo14 to finish off

                        \ If we get here then A is non-zero so we still have
                        \ more of the object to update on-screen, so we update
                        \ the variables and loop back to draw the next set of
                        \ 20 character columns to the right, dithering them in
                        \ the same way if required

 STA objYawWidth        \ Set the width of the on-screen object to A so it
                        \ contains the number of character columns we still have
                        \ to draw

 STA bufferColumns      \ Configure the buffer width to the correct size for the
                        \ second batch of character columns

 STA ditherOuterLoop    \ Set ditherOuterLoop to A, so the dithered effect in
                        \ the DitherScreenBuffer routine implements A outer
                        \ loops, where each inner loop dithers 255 pixels to the
                        \ screen

 JMP updo3              \ Jump back to updo3 to update the second part of the
                        \ on-screen object

ENDIF

.updo14

 LSR doNotDrawSights    \ Clear bit 7 of doNotDrawSights so the DrawSights
                        \ routine is enabled once again

 LDA sightsAreVisible   \ If bit 7 of sightsAreVisible is clear then the sights
 BPL updo15             \ are not currently being shown on-screen, so jump to
                        \ updo15 to skip the following

 SEI                    \ Disable interrupts to ensure that the screen doesn't
                        \ scroll while we are drawing the sights, as that could
                        \ corrupt the screen

 JSR DrawSights         \ Bit 7 of sightsAreVisible is set, so we need to draw
                        \ the sights that we removed when updating the object,
                        \ so call DrawSights to put them back

 CLI                    \ Re-enable interrupts

.updo15

 JMP updo1              \ We have finished updating the object, so jump to updo1
                        \ to reset the various dither-related variables and
                        \ return from the subroutine

