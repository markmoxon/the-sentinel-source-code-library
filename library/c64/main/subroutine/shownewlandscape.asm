\ ******************************************************************************
\
\       Name: ShowNewLandscape
\       Type: Subroutine
\   Category: Graphics
\    Summary: Initialise the game screen and draw a new, unscrolled landscape
\
\ ******************************************************************************

.ShowNewLandscape

 LDA #0                 \ Zero the screen offsets and character set offsets to
 STA xCharacterOffset   \ reset the scrolling position of the main game screen
 STA yCharacterOffset   \ so the top-left corner of screen memory matches the
 STA xScreenOffset      \ first character definition in character memory and
 STA yScreenOffset      \ the character sets align with the screen strips

 JSR SetupRasterLines   \ Calculate the raster interrupt lines for switching
                        \ between the five character sets

 LDA #6                 \ Set VIC register &27 to set the colour for sprite 0 to
 STA VIC+&27            \ colour 6 (blue)

 STA VIC+&25            \ Set VIC register &25 to set sprite extra colour 1 to
                        \ colour 6 (blue)

 JSR InitialiseSights   \ Initialise the variables used to manage the sights, so
                        \ the sights appear in the middle of the screen

 JSR DrawSights         \ Draw the sights on the screen (though they won't be
                        \ visible against the blue background)

                        \ We now draw the game screen by copying the screen
                        \ bitmap from the 25 screen buffers (one for each
                        \ character row) into the character definitions in the
                        \ five character sets in character memory
                        \
                        \ In the following loop, yCharacterOffset counts through
                        \ the character rows and corresponding screen buffers,
                        \ from 0 to 25

.snew1

 LDA #25                \ Set X = yCharacterOffset + 25
 CLC
 ADC yCharacterOffset
 TAX

 LDA bufferRowAddrLo-25,X   \ Set fromAddr(1 0) to the address of the screen row
 STA fromAddr               \ buffer whose number is yCharacterOffset
 LDA bufferRowAddrHi-25,X
 STA fromAddr+1

 JSR ShowBufferRow      \ Call ShowBufferRow to copy the contents of the screen
                        \ row buffer into the corresponding character set in
                        \ character memory

 INC yCharacterOffset   \ Increment yCharacterOffset to move on to the next row

 LDX yCharacterOffset   \ Loop back until we have copied all 25 screen buffers
 CPX #25                \ into character memory
 BNE snew1

                        \ We now copy the character definitions for the energy
                        \ icon and scanner row at the top of the screen from the
                        \ multicolour chararacter definitions at iconData into
                        \ the character sets
                        \
                        \ We copy the icon character definitions into characters
                        \ 240 to 249 in all five character sets, as any of the
                        \ character sets can end being used to draw the top part
                        \ of the screen
                        \
                        \ We can therefore display the energy icon and scanner
                        \ row using a combination of characters 240 to 249, and
                        \ it will display correctly irrespective of how far the
                        \ screen has been scrolled

 LDX #79                \ We need to copy ten character definitions with eight
                        \ bytes per definition, so set a byte counter in X to
                        \ to copy 80 bytes

.snew2

 LDA iconData,X         \ Set A to the X-th byte of iconData, which is where the
                        \ character definitions for the icons live

 STA characterSet4+240*8,X  \ Set the X-th byte of the character definition in
                            \ character set 4 to the byte in A

 STA characterSet3+240*8,X  \ Set the X-th byte of the character definition in
                            \ character set 3 to the byte in A

 STA characterSet2+240*8,X  \ Set the X-th byte of the character definition in
                            \ character set 2 to the byte in A

 STA characterSet1+240*8,X  \ Set the X-th byte of the character definition in
                            \ character set 1 to the byte in A

 STA characterSet0+240*8,X  \ Set the X-th byte of the character definition in
                            \ character set 0 to the byte in A

 DEX                    \ Decrement the byte counter

 BPL snew2              \ Loop back until we have defined characters 240 to 249
                        \ in all five character sets

 JSR RemoveSights       \ Remove the sights from the screen

 LDA #1                 \ Set VIC register &27 to set the colour for sprite 0 to
 STA VIC+&27            \ colour 1 (white)

 LDA #0                 \ Set VIC register &25 to set sprite extra colour 1 to
 STA VIC+&25            \ colour 0 (black)

 RTS                    \ Return from the subroutine

