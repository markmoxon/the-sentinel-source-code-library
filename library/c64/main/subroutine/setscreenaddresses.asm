\ ******************************************************************************
\
\       Name: SetScreenAddresses
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set the addresses of character and screen memory for the game's
\             multicolour text mode
\
\ ******************************************************************************

.SetScreenAddresses

 LDA #0                 \ Set VIC register &20 to set the border colour to the
 STA VIC+&20            \ colour number in bits 0-3 (i.e. colour 0, black)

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

 LDA #%01111000         \ Set VIC register &18 to set the following:
 STA VIC+&18            \
                        \   * Bits 1-3 = %100, so set the address of character
                        \     memory to offset &2000 to &27FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &6000 to &67FF)
                        \
                        \   * Bits 4-7 = %0111, so set the address of screen
                        \     memory to offset &1C00 to &1FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &5C00 to
                        \     &5FFF)

 CLI                    \ Enable interrupts again

 RTS                    \ Return from the subroutine

