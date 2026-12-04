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

 LDX #159               \ Clear 320 bytes

 LDA #%01010101         \ Colour 1

.enec1

 STA iconBuffer,X       \ ???
 STA iconBuffer+160,X
 DEX
 CPX #&FF
 BNE enec1
 RTS

ENDIF

