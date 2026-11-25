\ ******************************************************************************
\
\       Name: UseColumnBuffer
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Configure the column buffer for use
\  Deep dive: Screen buffers
\
\ ******************************************************************************

.UseColumnBuffer

 LDA #2                 \ Call ConfigureBuffer with A = 2 to set up the screen
 JSR ConfigureBuffer    \ buffer for use as a column buffer

                        \ Fall through into SetColumnBufferMax to set the
                        \ maximum and minimum pitch angles for the column buffer

