\ ******************************************************************************
\
\       Name: IRQHandler
\       Type: Subroutine
\   Category: Main game loop
\    Summary: The main interrupt handler, which gets run 50 times a second to
\             update the game state and check for game key presses
\  Deep dive: The interrupt handler
\             Panning and hardware scrolling
\             Dithering to the screen
\             The scanner
\             Enemy timers and state variables
\             Enemy tactics
\
\ ------------------------------------------------------------------------------
\
\ This routine is called exactly 50 times a second, and it does the following:
\
\   * Count down the sound timer
\
\   * If a game is not in progress (i.e. we are in the title screen rather than
\     playing a landscape), return from the handler
\
\   * If the Sentinel has won and bit 7 of drawLandscape is set, then call
\     DrawBlackDots to draw 80 random black dots for the game over screen, and
\     return from the handler
\
\   * If the game is paused, scan for the pause and volume keys and return from
\     the handler
\
\   * If a game is in progress and the Sentinel has not won and the game is not
\     paused, then:
\
\     * If scrollCounter is non-zero then call ScrollPlayerView (which
\       decrements scrollCounter) and ShowIconBuffer
\
\     * If the Sentinel has been activated, call UpdateEnemyTimers and
\       UpdateScanner
\
\     * If bit 7 of focusOnKeyAction is clear then the game is not currently
\       focusing effort on implementing a key action such as a landscape pan, so
\       scan for and process all the game keys
\
\ ******************************************************************************

.irqh1

IF _BBC_VERSION

 JMP (irq1Address)      \ Jump to the original address from IRQ1V to pass
                        \ control to the next interrupt handler

ELIF _C64_VERSION

 LDA CIA1+&0D           \ Read from register &0D of CIA1 to acknowledge any
                        \ interrupts and clear them

 LDA CIA2+&0D           \ Read from register &0D of CIA2 to acknowledge any
                        \ interrupts and clear them

 PLA                    \ Retrieve the value of A we stored on the stack at the
                        \ start of the interrupt routine, so it is preserved

 RTI                    \ Return from the interrupt handler

ENDIF

.IRQHandler

 SEI                    \ Disable interrupts so the following process isn't
                        \ interrupted by another interrupt

IF _BBC_VERSION

 LDA SHEILA+&6D         \ Set A to the 6522 User VIA interrupt flag register IFR
                        \ (SHEILA &6D)

 AND #%01000000         \ If bit 6 of the IFR is clear then this interrupt has
 BEQ irqh1              \ not been triggered by the 6522 User VIA timer 1
                        \ reaching zero, so jump to irqh1 to pass the interrupt
                        \ on to the next interrupt handler

                        \ If we get here then bit 6 of the IFR is set, so this
                        \ interrupt has been triggered by the 6522 User VIA
                        \ timer 1 reaching zero

 STA SHEILA+&6D         \ The AND instruction above leaves A containing bit 6
                        \ set and all other bits clear, so we can write this to
                        \ the IFR at SHEILA &6D to clear the timer 1 interrupt

 LDA &FC                \ Set A to the interrupt accumulator save register,
                        \ which restores A to the value it had on entering the
                        \ interrupt

 PHA                    \ Store A, X and Y on the stack so we can preserve them
 TXA                    \ across calls to the interrupt handler
 PHA
 TYA
 PHA

ELIF _C64_VERSION

 PHA                    \ Store A on the stack so we can preserve it across
                        \ calls to the interrupt handler

 LDA VIC+&19            \ If bit 7 of VIC register &19 is clear then there are
 BPL irqh1              \ no VIC interrupts to acknowledge, so jump to irqh1 to
                        \ return from the interrupt handler

 LDA #%00000001         \ This must be the raster line interrupt, so write a set
 STA VIC+&19            \ bit to bit 0 of VIC register &19 to acknowledge the
                        \ raster interrupt

 TXA                    \ Store X on the stack so we can preserve it across
 PHA                    \ calls to the interrupt handler

 TYA                    \ Store Y on the stack so we can preserve it across
 PHA                    \ calls to the interrupt handler

ENDIF

 CLD                    \ Clear the D flag to switch arithmetic to normal, in
                        \ case the interrupt was triggered during any BCD
                        \ calculations

IF _C64_VERSION

 LDA screenMode         \ If screenMode = 0 then the screen is in multicolour
 BEQ irqh4              \ bitmap mode and this is not the main game screen, so
                        \ jump to irqh4

                        \ If we get here then then the screen is in multicolour
                        \ text mode, so this is the game screen

 LDX screenStrip        \ Set X to the number of the screen strip that we drew
                        \ in the last interrupt

 DEX                    \ Decrement X to give us the number of the screen strip
                        \ we need to draw in this interrupt (as we work through
                        \ the strips in reverse numerical order, from strip 4 at
                        \ the top of the screen to strip 0 at the bottom of the
                        \ screen)

 BPL irqh2              \ If we just decremented X below zero then set X = 4, so
 LDX #4                 \ X iterates through 4, 3, 2, 1, 0 and repeats

.irqh2

 STX screenStrip        \ Update screenStrip with the number of the screen strip
                        \ is about to be drawn by the raster line

 LDA screenStripLine,X  \ Set VIC register &12 to the X-th entry from the table
 STA VIC+&12            \ at screenStripLine, which contains the raster line for
                        \ the middle of the last character row of the strip we
                        \ are about to draw

 LDA VIC+&11            \ Clear bit 7 of VIC register &11 to set the raster
 AND #%01111111         \ interrupt to be generated at the scan line we just set
 STA VIC+&11            \ in VIC register &12

 LDA screenStripAddr,X  \ Set VIC register &18 to the X-th entry from the table
 STA VIC+&18            \ at screenStripAddr, which sets the addresses of
                        \ character memory for the strip we are about to draw,
                        \ as follows:
                        \
                        \   * When drawing strip 4, character memory is at
                        \     offset &0000 to &07FF, which is &4000 to &47FF
                        \     within VIC-II bank 1
                        \
                        \   * When drawing strip 3, character memory is at
                        \     offset &0800 to &0FFF, which is &4800 to &4FFF
                        \     within VIC-II bank 1
                        \
                        \   * When drawing strip 2, character memory is at
                        \     offset &1000 to &17FF, which is &5000 to &57FF
                        \     within VIC-II bank 1
                        \
                        \   * When drawing strip 1, character memory is at
                        \     offset &1800 to &1FFF, which is &5800 to &5FFF
                        \     within VIC-II bank 1
                        \
                        \   * When drawing strip 0, character memory is at
                        \     offset &2000 to &27FF, which is &6000 to &67FF
                        \     within VIC-II bank 1
                        \
                        \ Screen memory remains at offset &3C00 to &3FFF
                        \ throughout the drawing process (i.e. &7C00 to &7FFF
                        \ within VIC-II bank 1)

 CPX doGameInterrupts   \ If doGameInterrupts = X then this is the penultimate
 BEQ irqh4              \ strip on-screen, which we chose in SetupScreenStrips
                        \ as the point in the raster process where we should run
                        \ the game-related parts of the interrupt handler
                        \
                        \ So jump to irqh4 to so this

 LDA drawLandscape      \ If bit 7 of drawLandscape is clear, skip the following
 BPL irqh3              \ to return from the interrupt handler

                        \ If bit 7 of drawLandscape is set then we are showing
                        \ the game over screen, which combines dithering of an
                        \ object to the screen while at the same time fading the
                        \ screen to black, to create the hypnotic effect of the
                        \ winning entity fading in and out of the screen as the
                        \ game ends

 LDA #4                 \ Draw 4 randomly positioned dots on the screen in
 JSR DrawBlackDots+2    \ colour 1 (black) to fade the screen to black in a
                        \ slowly decaying manner

.irqh3

 JMP irqh13             \ Jump to irqh13 to return from the interrupt handler

.irqh4

                        \ If we get here then then the screen is either in
                        \ multicolour bitmap mode (so it's a title screen) or
                        \ it's in multicolour text mode (for the main game) and
                        \ we have reached the screen strip in doGameInterrupts
                        \
                        \ In either case we now process the sound, and if
                        \ gameplay is in progress, we run the game-related part
                        \ of the interrupt handler (i.e. updating the enemy
                        \ timers, the scanner and so on)

 LDA soundIRQ           \ If bit 7 of soundIRQ is set then jump to irqh13 via
 BMI irqh3              \ irqh3 to return from the interrupt handler

                        \ Bit 7 of soundIRQ is clear so we process the sound for
                        \ this interrupt

 LDA #%10000000         \ Set bit 7 of soundIRQ so we do not process the sound
 STA soundIRQ           \ in the next interrupt (so this ensures we only process
                        \ the sound on every other frame)

ENDIF

 DEC soundCounter       \ Decrement the sound counter so we can detect when the
 BPL irqh5              \ current sound effect has finished, making sure it
 INC soundCounter       \ doesn't go below zero

.irqh5

IF _C64_VERSION

 LDA #3                 \ Process any sound effects in the background by calling
 JSR IRQHandlerSID1     \ the HandleSID1 and HandleSID2 via the vectors at
 JSR IRQHandlerSID2     \ IRQHandlerSID1 and IRQHandlerSID2
                        \
                        \ We call HandleSID1 with A = 3 because ???

ENDIF

 LDA gameInProgress     \ If bit 7 of gameInProgress is set then a game is not
 BMI irqh12             \ currently in progress and we are in the title and
                        \ preview screens, so jump to irqh12 to skip the
                        \ following and return from the interrupt handler
                        \ without updating the game state

 LDA sentinelHasWon     \ If bit 7 of sentinelHasWon is set then the Sentinel
 BMI irqh11             \ has won the game, so jump to irqh11 to draw black dots
                        \ on the game over screen (when it is showing)

 LDA gamePaused         \ If bit 7 of gamePaused is set then the game is paused,
 BMI irqh9              \ so jump to irqh9 to scan for the unpause and volume
                        \ keys and return from the interrupt handler

 LDA scrollCounter      \ If scrollCounter = 0 then we do not need to scroll the
 BEQ irqh6              \ player's landscape view, so jump to irqh6 to skip the
                        \ scrolling process

IF _BBC_VERSION

                        \ If we get here then we still have scrollCounter steps
                        \ to complete in the current scrolling process, so we
                        \ now do one scrolling step (ScrollPlayerView decrements
                        \ the counter in scrollCounter)

 JSR ScrollPlayerView   \ Scroll the screen and copy data from the screen buffer
                        \ into screen memory to implement the player's scrolling
                        \ landscape view

 JSR ShowIconBuffer     \ Display the contents of the icon screen buffer by
                        \ copying it into screen memory, as the scrolling
                        \ process will have scrolled this part of the screen, so
                        \ we need to redraw it to prevent the energy icons and
                        \ scanner from moving

ELIF _C64_VERSION

                        \ If we get here then we still have scrollCounter steps
                        \ to complete in the current scrolling process, so we
                        \ now flag that we need to do one scrolling step

 LDA #%10000000         \ Set bit 7 of performScroll to flag that we need to
 STA performScroll      \ scroll the landscape view in the main game loop

ENDIF

.irqh6

 LDA activateSentinel   \ If bit 7 of activateSentinel is set then the Sentinel
 BMI irqh7              \ has not yet been activated at the start of the game,
                        \ so jump to irqh7 to skip the following

IF _C64_VERSION

 LDA performScroll      \ If bit 7 of performScroll is set then we need to do a
 BMI irqh7              \ scroll of the landscape view in the main game loop
                        \ once we are done with the interrupt handler, so jump
                        \ to irqh7 to skip the following
                        \
                        \ We will update the enemy timers in the main loop when
                        \ scrolling, so this means we only update the scanner
                        \ when we are not scrolling

ENDIF

 JSR UpdateEnemyTimers  \ Update the timers that control the enemy tactics

 JSR UpdateScanner      \ Update the scanner, if required

.irqh7

 LDA focusOnKeyAction   \ If bit 7 of focusOnKeyAction is set then the game is
 BMI irqh12             \ currently focusing effort on implementing a key action
                        \ such as a landscape pan, so jump to irqh12 to skip the
                        \ following keyboard scan

IF _C64_VERSION

 LDA skipKeyboardCheck  \ If skipKeyboardCheck is zero then we do not need to
 BEQ irqh8              \ skip the keyboard check, so jump to irqh8 to check for
                        \ game key presses

 DEC skipKeyboardCheck  \ Otherwise decrement the skipKeyboardCheck counter

 BNE irqh12             \ If skipKeyboardCheck is still non-zero then jump to
                        \ irqh12 to return from the interrupt handler without
                        \ checking the keyboard
                        \
                        \ This configures the interrupt handler to skip a number
                        \ of keyboard checks, specifically at the start of the
                        \ ProcessGameplay routine where skipKeyboardCheck is set
                        \ to 2
                        \
                        \ Setting skipKeyboardCheck to 2 only skips keyboard
                        \ checking in one call to the interrupt handler rather
                        \ than two

.irqh8

ENDIF

 JSR CheckForKeyPresses \ Check for various game key presses and update the key
                        \ logger and relevant variables

 JMP irqh12             \ Jump to irqh12 to return from the interrupt handler

.irqh9

                        \ If we get here then the game is paused, so we scan for
                        \ key presses and discard them all except for the
                        \ unpause and volume keys

 LDY #13                \ Scan the keyboard for all game keys in the gameKeys
 JSR ScanForGameKeys    \ table except for the last one ("U" for U-turn)

                        \ We now reset the first three entries in the key
                        \ logger (i.e. entries 0 to 2), leaving the last entry
                        \ populated (i.e. entry 3, which records the volume,
                        \ pause and unpause key presses)

 LDX #2                 \ Set a loop counter in X for resetting three entries

 LDA #%10000000         \ Set A = %10000000 to reset the three entries, as the
                        \ set bit 7 indicates an empty entry in the logger

.irqh10

 STA keyLogger,X        \ Reset the X-th entry in the key logger

 DEX                    \ Decrement the loop counter

 BPL irqh10             \ Loop back until we have reset all four entries

 JMP irqh12             \ Jump to irqh12 to return from the interrupt handler

.irqh11

                        \ If we get here then the Sentinel has won the game, so
                        \ we draw black dots on the game over screen (when it is
                        \ showing)

 LDA drawLandscape      \ If bit 7 of drawLandscape is clear, skip the following
 BPL irqh12             \ to return from the interrupt handler

                        \ If bit 7 of drawLandscape is set then we are showing
                        \ the game over screen, which combines dithering of an
                        \ object to the screen while at the same time fading the
                        \ screen to black, to create the hypnotic effect of the
                        \ winning entity fading in and out of the screen as the
                        \ game ends

IF _BBC_VERSION

 JSR DrawBlackDots      \ Draw 80 randomly positioned dots on the screen in
                        \ colour 1 (black) to fade the screen to black in a
                        \ slowly decaying manner

ELIF _C64_VERSION

 LDA #4                 \ Draw 4 randomly positioned dots on the screen in
 JSR DrawBlackDots+2    \ colour 1 (black) to fade the screen to black in a
                        \ slowly decaying manner

ENDIF

.irqh12

IF _C64_VERSION

 LDA #0                 \ Clear bit 7 of soundIRQ so we process the sound in the
 STA soundIRQ           \ next interrupt (so this ensures we only process the
                        \ sound on every other frame)

.irqh13

ENDIF

 PLA                    \ Restore A, X and Y from the stack
 TAY
 PLA
 TAX
 PLA

 RTI                    \ Return from the interrupt handler

