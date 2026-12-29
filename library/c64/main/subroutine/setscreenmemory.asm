\ ******************************************************************************
\
\       Name: SetScreenMemory
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set up screen memory and clear the screen to a striped patten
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

                        \ We now fill memory from &5800 to &5FFF with ascending
                        \ numbers within each page, so each page gets filled
                        \ with 0, 1, 2, 3, 4, ... 252, 253, 254, 255
                        \
                        \ On returning from this routine, the ConfigureMachine
                        \ routine calls SetScreenAddresses, which sets screen
                        \ memory to &5C00 to &5FFF and character memory to &6000
                        \ to &67FF
                        \
                        \ By default, memory on the Commodore 64 is filled with
                        \ alternating &FF, &FF and &00, &00 pairs, along with a
                        \ sprinkling of other values
                        \
                        \ By this point we haven't changed anything memory at
                        \ &6000, so this means all the character definitions in
                        \ character memory consist of four lines of colour 3
                        \ (which we set to light green in the ResetColourRAM
                        \ routine) followed by four lines of background colour 0
                        \ (which we set to blue above), so this clears the
                        \ screen to a green/blue striped pattern with a light
                        \ sprinkling of light green, blue and black dots
                        \
                        \ There's no reason for filling character memory with
                        \ ascending character numbers to achieve this effect,
                        \ but perhaps it's to confuse anyone trying to crack the
                        \ code, as this is an echo of the scrolling routines for
                        \ the landscape view, while having nothing to do with
                        \ that part of the code at all

 LDX #0                 \ Set X to use as the offset into each page

.schr1

 TXA                    \ Set A to the offset in X

 STA &5C00,X            \ Set the number of the character at offset X within
 STA &5D00,X            \ each page of screen memory to the offset within that
 STA &5E00,X            \ page
 STA &5F00,X
 STA &5800,X
 STA &5900,X
 STA &5A00,X
 STA &5B00,X

 DEX                    \ Decrement the offset

 BNE schr1              \ Loop back until we have filled all eight pages with
                        \ ascending character numbers

 RTS                    \ Return from the subroutine

