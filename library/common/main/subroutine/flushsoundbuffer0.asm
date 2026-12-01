\ ******************************************************************************
\
\       Name: FlushSoundBuffer0
\       Type: Subroutine
\   Category: Sound
\    Summary: Flush the sound channel 0 buffer
\
\ ******************************************************************************

.FlushSoundBuffer0

IF _BBC_VERSION

 LDX #4                 \ Set X = 4 to denote the sound channel 0 buffer

ELIF _C64_VERSION

 LDX #0                 \ Set X = 0 to denote the sound channel 0 buffer

ENDIF

                        \ Fall through into FlushBuffer to flush the sound
                        \ channel 0 buffer

