\ ******************************************************************************
\
\       Name: PlayMusic
\       Type: Subroutine
\   Category: Sound
\    Summary: Play a piece of music
\  Deep dive: Music
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The number of the music to play (which is expressed as
\                       a byte offset into the music data at musicData):
\
\                         * 0 = hyperspace
\
\                         * 25 = player has just transferred onto the Sentinel's
\                                tower
\
\                         * 40 = U-turn
\
\                         * 50 = game over
\
\                         * 66 = landscape successfully finished
\
\ ******************************************************************************

.PlayMusic

 STA musicCounter       \ Set the musicCounter to the value in A to start the
                        \ music playing from this point

 LDA #3                 \ Set soundEffect = 3 to tell the ProcessSound routine
 STA soundEffect        \ that this is music and should therefore be processed
                        \ using the ProcessMusic routine

IF _C64_VERSION

 LDA #1                 \ ???
 STA soundData+24

ENDIF

 RTS                    \ Return from the subroutine

