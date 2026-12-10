\ ******************************************************************************
\
\       Name: SetScreenMemory
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set up screen memory so that each page gets filled with character
\             numbers 0, 1, 2, 3, 4, ... 252, 253, 254, 255
\
\ ******************************************************************************

.SetScreenMemory

 LDA #6                 \ Set VIC register &21 to set the background colour to
 STA VIC+&21            \ the colour number in bits 0-3 (i.e. colour 6, blue)

 LDA #0                 \ Set VIC register &22 to set extra background colour #1
 STA VIC+&22            \ to the colour number in bits 0-3 (i.e. colour 0,
                        \ black)

 LDA #1                 \ Set VIC register &23 to set extra background colour #2
 STA VIC+&23            \ to the colour number in bits 0-3 (i.e. colour 1,
                        \ white)

                        \ We now set the character numbers in screen memory to
                        \ the offset within the page, so each page gets filled
                        \ with 0, 1, 2, 3, 4, ... 252, 253, 254, 255

 LDX #0                 \ Set X to use as the offset into each page

.schr1

 TXA                    \ Set A to the offset in X

 STA SCREEN_RAM+&400,X  \ Set the number of the character at offset X within
 STA SCREEN_RAM+&500,X  \ each page of screen memory to the offset within that
 STA SCREEN_RAM+&600,X  \ page
 STA SCREEN_RAM+&700,X
 STA SCREEN_RAM,X
 STA SCREEN_RAM+&100,X
 STA SCREEN_RAM+&200,X
 STA SCREEN_RAM+&300,X

 DEX                    \ Decrement the offset

 BNE schr1              \ Loop back until we have filled all eight pages with
                        \ ascending character numbers

 RTS                    \ Return from the subroutine

