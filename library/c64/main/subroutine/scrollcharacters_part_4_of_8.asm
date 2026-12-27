\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 4 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Update character memory with the new parts of the screen from the
\             screen buffer and update the raster lines for the scrolled screen
\
\ ******************************************************************************

.char17

 STY yStoreUpCharacter  \ Store the value of Y in yStoreUpCharacter so we can
                        \ restore it after the following subroutine calls

 JSR ShowScreenBuffer-2 \ Update the player's scrolling landscape view by
                        \ copying the relevant parts of the screen buffer into
                        \ character memory for the pan in lastPanKeyPressed

 JSR SetupRasterLines   \ Calculate the raster interrupt lines for switching
                        \ between the five character sets

 LDY yStoreUpCharacter  \ Retrieve the value of Y that we stored above, so it
                        \ contains the number of the "character above" once
                        \ again

