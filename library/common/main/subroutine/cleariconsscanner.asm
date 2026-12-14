\ ******************************************************************************
\
\       Name: ClearIconsScanner
\       Type: Subroutine
\   Category: Scanner/energy row
\    Summary: Clear the energy icon and scanner row at the top of the screen
\  Deep dive: The energy icons
\             The scanner
\
\ ******************************************************************************

.ClearIconsScanner

IF _BBC_VERSION

 LDA #0                 \ Set xIconCounter = 0 so we start drawing from the left
 STA xIconCounter       \ edge of the screen

.enec1

 LDA #0                 \ Draw a blank icon into the top part of the screen (via
 JSR DrawIcon           \ the icon screen buffer at iconBuffer) and move along
                        \ to the right, incrementing xIconCounter as we do

 LDA xIconCounter       \ Loop back to keep drawing blank icons until we have
 CMP #40                \ cleared column 39, at which point we have cleared the
 BCC enec1              \ entire row

 JMP ShowIconBuffer     \ Display the contents of the icon screen buffer by
                        \ copying it into screen memory, which will clear the
                        \ row on-screen, and return from the subroutine using a
                        \ tail call

ELIF _C64_VERSION

 LDX #159               \ We clear the energy icon and scanner row by setting
                        \ the 320 bytes in the character row to colour 1
                        \ (black), so set a byte counter in X to clear 160 bytes

 LDA #%01010101         \ Set A to a four-pixel byte in colour 1 (black)

.enec1

 STA iconBuffer,X       \ Set the X-th byte in the first half of the icon buffer
                        \ to the pixel byte in A

 STA iconBuffer+160,X   \ Set the X-th byte in the second half of the icon
                        \ buffer to the pixel byte in A

 DEX                    \ Decrement the byte counter

 CPX #&FF               \ Loop back until we decrement the byte counter to -1,
 BNE enec1              \ at which point we have cleared all 320 bytes

 RTS                    \ Return from the subroutine

ENDIF

