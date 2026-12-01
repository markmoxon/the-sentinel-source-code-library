\ ******************************************************************************
\
\       Name: FlushSoundBuffers
\       Type: Subroutine
\   Category: Sound
\    Summary: Flush all the sound channel buffers
\
\ ******************************************************************************

.FlushSoundBuffers

IF _BBC_VERSION

 LDX #7                 \ To flush all four sound channel buffers we need to
                        \ pass the values 4, 5, 6 and 7 to the FlushBuffer
                        \ routine, so set X to loop through those values

ELIF _C64_VERSION

 LDX #2                 \ To flush all three sound channel buffers we need to
                        \ pass the values 2, 1 and 0 to the FlushBuffer
                        \ routine, so set X to loop through those values

ENDIF

.fbuf1

 JSR FlushBuffer        \ Call FlushBuffer to flush the buffer specified in X

 DEX                    \ Decrement the loop counter

IF _BBC_VERSION

 CPX #4                 \ Loop back until we have flushed the buffers for all
 BCS fbuf1              \ four sound channels

ELIF _C64_VERSION

 BPL fbuf1              \ Loop back until we have flushed the buffers for all
                        \ three sound channels

ENDIF

 RTS                    \ Return from the subroutine

