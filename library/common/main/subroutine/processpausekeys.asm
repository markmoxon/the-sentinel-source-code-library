\ ******************************************************************************
\
\       Name: ProcessPauseKeys
\       Type: Subroutine
\   Category: Keyboard
IF _BBC_VERSION
\    Summary: Pause or unpause the game when COPY or DELETE are pressed
ELIF _C64_VERSION
\    Summary: Pause or unpause the game when cursor left/right or cursor up/down
\             are pressed
ENDIF
\  Deep dive: The scanner
\
\ ******************************************************************************

.ProcessPauseKeys

IF _BBC_VERSION

 LDA keyLogger+3        \ Set A to the key logger entry for "7", "8", COPY and
                        \ DELETE (volume down, volume up, pause, unpause)

ELIF _C64_VERSION

 LDA keyLogger+3        \ Set A to the key logger entry for "7", "8", cursor
                        \ left/right and cursor up/down (volume down, volume up,
                        \ pause, unpause)

ENDIF

 BMI paws2              \ If there is no key press in the key logger entry, jump
                        \ to paws2 to return from the subroutine

IF _BBC_VERSION

 CMP #2                 \ If A <> 2 then COPY is not being pressed, so jump to
 BNE paws2              \ paws2 to check for DELETE

                        \ If we get here then COPY is being pressed, so we need
                        \ to pause the game

ELIF _C64_VERSION

 CMP #2                 \ If A <> 2 then cursor left/right is not being pressed,
 BNE paws2              \ so jump to paws2 to check for cursor up/down

                        \ If we get here then cursor left/right is being
                        \ pressed, so we need to pause the game

ENDIF

 ROR gamePaused         \ Set bit 7 of gamePaused to indicate that the game is
                        \ paused (this works because the CMP above returned an
                        \ equality, so the C flag is set and ready to be rotated
                        \ into bit 7 of gamePaused)

 LDA #8                 \ Update the scanner so it's filled with colour 3 (e.g.
 JSR UpdateScannerNow   \ green in landscape 0000), to show that the game is
                        \ paused (calling UpdateScannerNow ensures the scanner
                        \ is updated irrespective of whether the scanner is
                        \ currently enabled in-game)

 JSR FlushSoundBuffers  \ Flush all the sound channel buffers

.paws1

IF _BBC_VERSION

 LDA keyLogger+3        \ Set A to the key logger entry for "7", "8", COPY and
                        \ DELETE (volume down, volume up, pause, unpause)

 CMP #3                 \ If A <> 3 then DELETE is not being pressed, so jump to
 BNE paws1              \ paws1 to check for key presses (or wait until no key
                        \ is being pressed)

ELIF _C64_VERSION

 LDA keyLogger+3        \ Set A to the key logger entry for "7", "8", cursor
                        \ left/right and cursor up/down (volume down, volume up,
                        \ pause, unpause)

 CMP #3                 \ If A <> 3 then cursor up/down is not being pressed, so
 BNE paws1              \ jump to paws1 to check for key presses (or wait until
                        \ no key is being pressed)

ENDIF

 LDA #0                 \ Update the scanner so it's filled with black, so the
 JSR UpdateScannerNow   \ game can resume with a blank scanner (calling
                        \ UpdateScannerNow ensures the scanner is updated
                        \ irrespective of whether the scanner is currently
                        \ enabled in-game)

 LSR gamePaused         \ Clear bit 7 of gamePaused to indicate that the game is
                        \ unpaused

.paws2

 RTS                    \ Return from the subroutine

