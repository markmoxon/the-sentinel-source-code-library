\ ******************************************************************************
\
\       Name: MainGameLoop (Part 1 of 2)
\       Type: Subroutine
\   Category: Main game loop
\    Summary: The main game loop for playing a landscape
\  Deep dive: Program flow of the main game loop
\
\ ******************************************************************************

.MainGameLoop

                        \ If we get here then we have either started a brand new
                        \ game or we jumped here from part 2 when one of the
                        \ following occurred:
                        \
                        \   * The Sentinel has won
                        \
                        \   * The player has moved to a new tile
                        \
                        \   * The player has performed a U-turn
                        \
                        \   * The player has pressed the quit game key

 JSR FlushSoundBuffers  \ Flush all the sound channel buffers

 LDA quitGame           \ If bit 7 of quitGame is clear then the player has not
 BPL game1              \ pressed function key f1 to quit the game, so jump to
                        \ game 1 to keep playing the game

 JMP MainTitleLoop      \ The player has pressed function key f1 to quit the
                        \ game, so jump to MainTitleLoop to restart the game

.game1

                        \ If we get here then we have either started a brand new
                        \ landscape or we jumped to MainGameLoop from part 2
                        \ when one of the following occurred:
                        \
                        \   * The Sentinel has won
                        \
                        \   * The player has moved to a new tile
                        \
                        \   * The player has performed a U-turn

 LDA sentinelHasWon     \ If bit 7 of sentinelHasWon is set then the player has
 BMI game6              \ run out of energy either by trying to hyperspace or by
                        \ being absorbed, so jump to game6 to restart the
                        \ landscape

                        \ If we get here then we have either started a brand new
                        \ landscape or we jumped to MainGameLoop from part 2
                        \ when the player moved to a new tile or performed a
                        \ U-turn
                        \
                        \ In both cases we need to generate a brand new
                        \ landscape view

IF _BBC_VERSION

 LDA #4                 \ Set all four logical colours to physical colour 4
 JSR SetColourPalette   \ (blue), so this blanks the entire screen to blue

ELIF _C64_VERSION

 LDA #6                 \ Set all four logical colours to physical colour 6
 JSR SetColourPalette   \ (blue), so this blanks the entire screen to blue

ENDIF

 LDA #0                 \ Set screenOrBuffer = 0 to configure the drawing
 STA screenOrBuffer     \ routines to draw directly onto the screen (as opposed
                        \ to drawing into the screen buffer)

 STA lastPanKeyPressed  \ Zero lastPanKeyPressed so that when we draw the whole
                        \ landscape view onto the screen below, we draw it in
                        \ character columns, working from left to right, in the
                        \ same order as we would for a pan to the right (which
                        \ is what a zero value of lastPanKeyPressed usually
                        \ represents)

 STA sightsByteCount    \ Set sightsByteCount to zero to reset the sights pixel
                        \ byte stash

 STA sightsAreVisible   \ Clear bit 7 of sightsAreVisible to indicate that the
                        \ sights are not visible

IF _BBC_VERSION

 JSR SetScannerAndPause \ Set scannerUpdate to zero to prevent scanner updates
                        \
                        \ This routine also performs a delay of 40 empty loops
                        \ of 256 iterations each (i.e. 10,240 loops)

ELIF _C64_VERSION

 STA scannerUpdate      \ Set scannerUpdate to zero to prevent scanner updates

 STA VIC+&15            \ Clear bits 0 to 7 of VIC register &15 to disable all
                        \ eight sprites

ENDIF

 LDA playerObject       \ Set viewingObject to the object number of the player,
 STA viewingObject      \ so the landscape view gets drawn from the perspective
                        \ of the player

 BIT hyperspaceEndsGame \ If bit 7 of hyperspaceEndsGame is clear then the game
 BPL game2              \ has not ended because of a hyperspace, so jump to
                        \ game2 to draw the landscape

                        \ If we get here then the game has ended because the
                        \ player performed a hyperspace

 BVS FinishLandscape    \ If bit 6 of hyperspaceEndsGame is set then the game
                        \ has ended because the player has hyperspaced from the
                        \ Sentinel's tower, thus winning the game, so jump to
                        \ FinishLandscape to process winning the landscape

                        \ If we get here then bit 6 of hyperspaceEndsGame is
                        \ clear and the player has run out of energy by trying
                        \ to hyperspace without being able to create a robot
                        \ into which they can hyperspace

 JSR ClearScreen        \ Clear the screen

 JMP game4              \ Jump to game4 to skip drawing the landscape view, as
                        \ the game has ended

.game2

 LDA uTurnStatus        \ If bit 7 of uTurnStatus is set then we just performed
 BMI game3              \ a U-turn in the ProcessActionKeys routine, so jump to
                        \ game3 to skip the following instruction, as we don't
                        \ need to recalculate tile visibility if we are turning
                        \ around (as the player hasn't moved)

 JSR GetTileVisibility  \ For each tile in the landscape, calculate whether the
                        \ player can see that tile, to speed up the process of
                        \ drawing the landscape

IF _C64_VERSION

 JSR CacheTileAngles    \ Cache the pitch and yaw angles for all tile corners,
                        \ to speed up the calculations in the GetTileViewAngles
                        \ routine

ENDIF

.game3

 JSR ClearScreen        \ Clear the screen

 JSR DrawLandscapeView  \ Draw the landscape view

 JSR UpdateIconsScanner \ Update the icons in the top-left corner of the screen
                        \ to show the player's current energy level and redraw
                        \ the scanner box

.game4

IF _C64_VERSION

 JSR ShowNewLandscape   \ Initialise the game screen and draw a new, unscrolled
                        \ landscape

ENDIF

 LDA #25                \ Set screenOrBuffer = 25 to configure the drawing
 STA screenOrBuffer     \ routines to draw into the screen buffer (as opposed
                        \ to drawing directly onto the screen)

 LDA #2                 \ Call ConfigureBuffer with A = 2 to set up the screen
 JSR ConfigureBuffer    \ buffer for use as a column buffer

.game5

 JSR ProcessSound       \ Process any sounds or music that are being made in the
                        \ background

 LDA musicCounter       \ Loop back to keep calling ProcessSound until bit 7 of
 BPL game5              \ musicCounter is clear, so if any music is being
                        \ played, we wait until it has finished

 LDA #&83               \ Set the palette to the first set of colours from the
 JSR SetColourPalette   \ colourPalettes table, which the SpawnEnemies routine
                        \ set to the correct palette for playing the game (so
                        \ for landscape 0000 that would be blue, black, white
                        \ and green, for example)

 LDA hyperspaceEndsGame \ Set A to the hyperspace status flag

 BPL game7              \ If bit 7 of hyperspaceEndsGame is clear then the game
                        \ has not ended because of a hyperspace, so jump to
                        \ part 2 to move on to the main game loop itself

                        \ If we get here then the game has ended because of a
                        \ hyperspace, and it must be because the player ran out
                        \ of energy, as otherwise we would have taken the branch
                        \ to part 2 above

 STA sentinelHasWon     \ Set bit 7 of sentinelHasWon to indicate that the
                        \ player has run out of energy and the Sentinel has won

 LDA #6                 \ Set soundEffect = 6 so the sound is processed as the
 STA soundEffect        \ game over sound

 LDA #5                 \ The Sentinel has won, so display the game over screen
 JSR ShowGameOverScreen \ with A = 5, so we decay the screen to black with a
                        \ mass of 5 * 2400 = 12,000 randomly placed black dots

.game6

                        \ If we get here then we restart the landscape by
                        \ resetting all the game variables, initialising the
                        \ the seed number generator and jumping into the main
                        \ title loop to preview the landscape and play the game

 JSR ResetVariables     \ Reset all the game's main variables

 LDY landscapeNumberHi  \ Set (Y X) = landscapeNumber(Hi Lo)
 LDX landscapeNumberLo

 JSR InitialiseSeeds    \ Initialise the seed number generator to generate the
                        \ sequence of seed numbers for the landscape number in
                        \ (Y X) and set maxNumberOfEnemies and the landscapeZero
                        \ flag accordingly

 JMP main4              \ Jump to main4 in the main title loop to restart the
                        \ landscape without having to enter the landscape's
                        \ secret code again

