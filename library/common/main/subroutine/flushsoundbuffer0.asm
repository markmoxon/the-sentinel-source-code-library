\ ******************************************************************************
\
\       Name: FlushSoundBuffer0
\       Type: Subroutine
\   Category: Sound
\    Summary: Flush the sound channel 0 buffer
\
\ ******************************************************************************

.FlushSoundBuffer0

 LDX #4                 \ Set X = 4 to denote the sound channel 0 buffer

                        \ Fall through into FlushBuffer to flush the sound
                        \ channel 0 buffer

