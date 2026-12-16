\ ******************************************************************************
\
\       Name: FlushBuffer
\       Type: Subroutine
\   Category: Sound
IF _BBC_VERSION
\    Summary: Flush the specified buffer
ELIF _C64_VERSION
\    Summary: Flush the specified sound buffer
ENDIF
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
IF _BBC_VERSION
\   X                   The number of the buffer to flush:
\
\                         * 0 = keyboard buffer
\
\                         * 4 = sound channel 0 buffer
\
\                         * 5 = sound channel 1 buffer
\
\                         * 6 = sound channel 2 buffer
\
\                         * 7 = sound channel 3 buffer
ELIF _C64_VERSION
\   X                   The number of the sound buffer to flush:
\
\                         * 0 = sound channel 0 buffer
\
\                         * 1 = sound channel 1 buffer
\
\                         * 2 = sound channel 2 buffer
ENDIF
\
\ ******************************************************************************

.FlushBuffer

 LDA #21                \ Call OSBYTE with A = 21 to flush buffer X, returning
 JMP OSBYTE             \ from the subroutine using a tail call

