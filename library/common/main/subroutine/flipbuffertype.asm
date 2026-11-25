\ ******************************************************************************
\
\       Name: FlipBufferType
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Flip the buffer type between buffer type 0 (left row buffer) and
\             buffer type 1 (right row buffer)
\  Deep dive: Screen buffers
\
\ ******************************************************************************

.FlipBufferType

 LDA screenBufferType   \ Flip bit 0 of screenBufferType to swap between buffer
 AND #1                 \ type 0 (left row buffer) and buffer type 1 (right row
 EOR #1                 \ buffer)

                        \ Fall through into ConfigureBuffer to configure the new
                        \ buffer type

