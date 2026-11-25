\ ******************************************************************************
\
\       Name: FlushBuffer
\       Type: Subroutine
\   Category: Sound
\    Summary: Flush the specified buffer
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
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
\
\ ******************************************************************************

.FlushBuffer

 LDA #21                \ Call OSBYTE with A = 21 to flush buffer X, returning
 JMP OSBYTE             \ from the subroutine using a tail call

