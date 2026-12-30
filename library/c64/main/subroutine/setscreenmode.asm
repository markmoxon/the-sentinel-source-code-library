\ ******************************************************************************
\
\       Name: SetScreenMode
\       Type: Subroutine
\   Category: Graphics
\    Summary: Change the screen mode to either multicolour bitmap mode or
\             multicolour text mode
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The screen mode to switch to:
\
\                         * Bit 7 clear = multicolour bitmap mode with the
\                                         bitmap at &E000 to &FFFF and colour
\                                         data at &CC00 to &CFFF (title screen)
\
\                         * Bit 7 set = multicolour text mode with character
\                                       memory at &4000 to &47FF and screen
\                                       memory at &7C00 to &7FFF (main game
\                                       screen)
\
\ ******************************************************************************

.SetScreenMode

 STA screenMode         \ Store the new screen mode in screenMode

 TAX                    \ If bit 7 of the screen mode is set then jump to mode1
 BMI mode1              \ to switch to multicolour text mode

                        \ If we get here then we switch to multicolour bitmap
                        \ mode

 SEI                    \ Disable interrupts while we configure the VIC-II and
                        \ CIA chips

 LDA CIA2+&02           \ Set bits 0-1 of CIA2 port A to the output direction
 ORA #%00000011         \ so we can write to the VIC-II bank selector, which is
 STA CIA2+&02           \ mapped here (0 means input, 1 means output)

 LDA CIA2+&00           \ Set bits 0-1 of CIA2 port A to configure the VIC-II to
 AND #%11111100         \ use bank 1 (&C000 to &FFFF)
 STA CIA2+&00

 LDA #%00111011         \ Set VIC register &11 to configure the screen control
 STA VIC+&11            \ register as follows:
                        \
                        \   * Bits 0-2 = vertical raster scroll of 3
                        \
                        \   * Bit 3 set = screen height of 25 rows
                        \
                        \   * Bit 4 set = enable screen
                        \
                        \   * Bit 5 set = bitmap mode
                        \
                        \   * Bit 6 clear = extended background mode off
                        \
                        \   * Bit 7 = bit 9 of raster line for interrupt

 LDA #%00111000         \ Set VIC register &18 to set the following:
 STA VIC+&18            \
                        \   * Bits 1-3 = %100, so set the address of the screen
                        \     bitmap to offset &2000 to &3FFF within the VIC-II
                        \     bank at &C000 (so the bitmap is at &E000 to &FFFF)
                        \
                        \   * Bits 4-7 = %0011, so set the address of screen
                        \     memory to offset &0C00 to &0FFF within the VIC-II
                        \     bank at &C000 (so the screen's colour data is at
                        \     &CC00 to &CFFF)

 CLI                    \ Enable interrupts again

 LDA COLOUR_RAM         \ Set the 1000 bytes in colour RAM to the colour defined
 AND #%00000111         \ in bits 0 to 2 of the first byte in colour RAM, so
 JSR SetColourRAM       \ this sets colour 3 for the whole screen to the colour
                        \ defined in the first character block

 LDA #100               \ Set VIC register &12 to 100, so along with bit 7 of
 STA VIC+&12            \ VIC register &11, this sets the raster interrupt to be
                        \ generated when the raster reaches line 100

 RTS                    \ Return from the subroutine

.mode1

                        \ If we get here then we switch to multicolour text mode

 SEI                    \ Disable interrupts while we configure the VIC-II and
                        \ CIA chips

 LDA CIA2+&02           \ Set bits 0-1 of CIA2 port A to the output direction
 ORA #%00000011         \ so we can write to the VIC-II bank selector, which is
 STA CIA2+&02           \ mapped here (0 means input, 1 means output)

 LDA CIA2+&00           \ Set bits 0-1 of CIA2 port A to configure the VIC-II to
 AND #%11111100         \ use bank 1 (&4000 to &7FFF)
 ORA #%00000010         \
 STA CIA2+&00           \ The bank number is inverted, so setting bits 0-1 to
                        \ %10 actually sets bank %01

 LDA #%00011011         \ Set VIC register &11 to configure the screen control
 STA VIC+&11            \ register as follows:
                        \
                        \   * Bits 0-2 = vertical raster scroll of 3
                        \
                        \   * Bit 3 set = screen height of 25 rows
                        \
                        \   * Bit 4 set = enable screen
                        \
                        \   * Bit 5 clear = text mode
                        \
                        \   * Bit 6 clear = extended background mode off
                        \
                        \   * Bit 7 = bit 9 of raster line for interrupt

 LDA #%11110000         \ Set VIC register &18 to set the following:
 STA VIC+&18            \
                        \   * Bits 1-3 = %000, so set the address of character
                        \     memory to offset &0000 to &07FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4000 to &47FF)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 CLI                    \ Enable interrupts again

 LDA COLOUR_RAM         \ Set the 1000 bytes in colour RAM to the colour defined
 ORA #%00001000         \ in bits 0 to 2 of the first byte in colour RAM, with
 JSR SetColourRAM       \ bit 3 set to indicate that the characters in this
                        \ screen mode are multicolour (so they have four colours
                        \ as defined in the VIC registers and colour RAM, as
                        \ opposed to being single colour characters)
                        \
                        \ So this sets colour 3 for the whole screen to the
                        \ colour defined in the first character block

 LDA #5                 \ Set VIC register &26 to set sprite extra colour 2 to
 STA VIC+&26            \ the colour number in bits 0-3 (i.e. colour 5, green)

                        \ Fall into ResetGameScreen to reset the characters in
                        \ screen memory for the main game screen by filling
                        \ screen memory at &7C00 with ascending character
                        \ numbers

