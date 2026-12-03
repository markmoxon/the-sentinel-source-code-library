\ ******************************************************************************
\
\       Name: DrawStars
\       Type: Subroutine
\   Category: Graphics
IF _BBC_VERSION
\    Summary: Draw 80 randomly positioned stars on the screen in colour 2
\             (white, yellow, cyan or red)
ELIF _C64_VERSION
\    Summary: Draw 40 randomly positioned stars on the screen in colour 2
\             (white, yellow, cyan or red)
ENDIF
\  Deep dive: Random number generation
\
\ ******************************************************************************

.DrawStars

 LDA #%10000000         \ Set bit 7 of A to pass to the DrawRandomDots routine
                        \ so we draw random dots on-screen in colour 2 to look
                        \ like stars

IF _BBC_VERSION

 BNE DrawRandomDots     \ Jump to DrawRandomDots to draw 80 coloured dots on the
                        \ screen (this BNE is effectively a JMP as A is never
                        \ zero)

ELIF _C64_VERSION

 BNE DrawRandomDots     \ Jump to DrawRandomDots to draw 40 coloured dots on the
                        \ screen (this BNE is effectively a JMP as A is never
                        \ zero)

ENDIF

