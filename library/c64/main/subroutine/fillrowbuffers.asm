\ ******************************************************************************
\
\       Name: FillRowBuffers
\       Type: Subroutine
\   Category: Graphics
\    Summary: Fill the screen buffers for character rows 0 to 7 with alternating
\             lines for the sky, for vertical panning
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The fill colour as a four-pixel byte in colour 0 or 1
\
\   X                   The offset of the last byte to fill within each quarter
\                       of the screen buffer:
\
\                         * 78 = fill bytes at even offsets within the buffers,
\                                i.e. offsets 0, 2, 4 ... 316, 318
\
\                         * 79 = fill bytes at odd offsets within the buffers,
\                                i.e. offsets 1, 3, 5 ... 317, 319
\
\ ******************************************************************************

.FillRowBuffers

 STA screenBufferRow0,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow0+80,X  \ buffer for character row 0
 STA screenBufferRow0+160,X
 STA screenBufferRow0+240,X

 STA screenBufferRow1,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow1+80,X  \ buffer for character row 1
 STA screenBufferRow1+160,X
 STA screenBufferRow1+240,X

 STA screenBufferRow2,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow2+80,X  \ buffer for character row 2
 STA screenBufferRow2+160,X
 STA screenBufferRow2+240,X

 STA screenBufferRow3,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow3+80,X  \ buffer for character row 3
 STA screenBufferRow3+160,X
 STA screenBufferRow3+240,X

 STA screenBufferRow4,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow4+80,X  \ buffer for character row 4
 STA screenBufferRow4+160,X
 STA screenBufferRow4+240,X

 STA screenBufferRow5,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow5+80,X  \ buffer for character row 5
 STA screenBufferRow5+160,X
 STA screenBufferRow5+240,X

 STA screenBufferRow6,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow6+80,X  \ buffer for character row 6
 STA screenBufferRow6+160,X
 STA screenBufferRow6+240,X

 STA screenBufferRow7,X     \ Fill the X-th byte in each quarter of the screen
 STA screenBufferRow7+80,X  \ buffer for character row 7
 STA screenBufferRow7+160,X
 STA screenBufferRow7+240,X

 DEX                    \ Decrement the byte counter in X twice, so we fill
 DEX                    \ every other byte in the buffer

 BPL FillRowBuffers     \ Loop back until we have filled the number of bytes
                        \ specified in X

 RTS                    \ Return from the subroutine

