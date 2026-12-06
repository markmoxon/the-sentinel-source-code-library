\ ******************************************************************************
\
\       Name: DrawBlackDots
\       Type: Subroutine
\   Category: Graphics
\    Summary: Draw 80 randomly positioned dots on the screen in colour 1 (black)
\  Deep dive: Dithering to the screen
\             Random number generation
\
\ ******************************************************************************

.DrawBlackDots

 LDA #0                 \ Clear bit 7 of A to pass to the DrawRandomDots routine
                        \ so we draw random black dots on the screen to fade the
                        \ screen to black in a slowly decaying manner

                        \ Fall through into DrawRandomDots to draw 80 black dots
                        \ on the screen

