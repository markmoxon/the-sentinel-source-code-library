\ ******************************************************************************
\
\       Name: DrawStars
\       Type: Subroutine
\   Category: Graphics
\    Summary: Draw 80 randomly positioned stars on the screen in colour 2
\             (white, yellow, cyan or red)
\  Deep dive: Random number generation
\
\ ******************************************************************************

.DrawStars

 LDA #%10000000         \ Set bit 7 of A to pass to the DrawRandomDots routine
                        \ so we draw random dots on-screen in colour 2 to look
                        \ like stars

 BNE DrawRandomDots     \ Jump to DrawRandomDots to draw 80 coloured dots on the
                        \ screen (this BNE is effectively a JMP as A is never
                        \ zero)

