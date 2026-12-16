\ ******************************************************************************
\
\       Name: DrawSights
\       Type: Subroutine
\   Category: Sights
\    Summary: Draw the sights on the screen
\
\ ******************************************************************************

.DrawSights

 LDA doNotDrawSights    \ If bit 7 of doNotDrawSights is set then we do not draw
 BMI dras1              \ the sights, so jump to dras1 to return from the
                        \ subroutine

                        \ The sights are in sprite 0, so we set the coordinates
                        \ as follows:
                        \
                        \   x-coordinate = (xSightsSprite + 7) * 2
                        \
                        \   y-coordinate = 256 - (ySightsSprite + 7)
                        \
                        \ We add 7 to the x-coordinate so we position the centre
                        \ of the sprite at the coordinates, and we double the
                        \ result because there are two bytes per pixel across
                        \ the screen
                        \
                        \ We add 7 to the y-coordinate so we position the centre
                        \ of the sprite at the coordinates, and we subtract the
                        \ result ySightsSprite from the screen height of 256
                        \ because the origin for the value in ySightsSprite is
                        \ at the bottom-left of the screen but the origin for
                        \ the VIC II is at the top-left of the screen

 LDA #249               \ Set the y-coordinate for sprite 0 in VIC register &00
 SEC                    \ to 256 - (ySightsSprite + 7), i.e. 249 - ySightsSprite
 SBC ySightsSprite
 STA VIC+&01

 LDA #0                 \ Set (xSightsSpriteHi A) = xSightsSprite * 2
 STA xSightsSpriteHi
 LDA xSightsSprite
 ASL A
 ROL xSightsSpriteHi

 CLC                    \ Set the following:
 ADC #14                \                         
                        \   (xSightsSpriteHi A) = (xSightsSpriteHi A) + 14
                        \                       = (xSightsSprite * 2) + 14
                        \                       = (xSightsSprite + 7) * 2
                        \
                        \ starting with the low bytes

 STA VIC+&00            \ Store the low byte of (xSightsSpriteHi A) in VIC
                        \ register &00 to set bits 0-7 of the x-coordinate for
                        \ sprite 0

 LDA xSightsSpriteHi    \ Calculate the high byte of the above additon
 ADC #0
 STA xSightsSpriteHi

 LDA VIC+&10            \ Set bit 0 of VIC register &10 to bit 0 of the high
 AND #%11111110         \ byte of (xSightsSpriteHi A), which sets bit 8 of the
 ORA xSightsSpriteHi    \ x-coordinate for sprite 0 to bit 8 of the calculation
 STA VIC+&10

 LDA VIC+&15            \ Set bit 0 of VIC register &15 to enable sprite 0, so
 ORA #%00000001         \ the sights are shown on-screen
 STA VIC+&15

.dras1

 RTS                    \ Return from the subroutine

