\ ******************************************************************************
\
\       Name: FillColumnBuffers
\       Type: Subroutine
\   Category: Graphics
\    Summary: Fill the first 128 bytes of the screen buffers for character rows
\             0 to 23 with alternating lines for the sky, for sideways panning
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The fill colour as a four-pixel byte in colour 0 or 1
\
\   X                   The offset of the last byte to fill within each screen
\                       buffer:
\
\                         * 126 = fill bytes at even offsets within the buffers,
\                                 i.e. offsets 0, 2, 4 ... 124, 126
\
\                         * 127 = fill bytes at odd offsets within the buffers,
\                                 i.e. offsets 1, 3, 5 ... 125, 127
\
\ ******************************************************************************

.FillColumnBuffers

 STA screenBufferRow0,X \ Fill the X-th byte in each screen buffer with the
 STA screenBufferRow1,X \ pixel byte in A
 STA screenBufferRow2,X
 STA screenBufferRow3,X
 STA screenBufferRow4,X
 STA screenBufferRow5,X
 STA screenBufferRow6,X
 STA screenBufferRow7,X
 STA screenBufferRow8,X
 STA screenBufferRow9,X
 STA screenBufferRow10,X
 STA screenBufferRow11,X
 STA screenBufferRow12,X
 STA screenBufferRow13,X
 STA screenBufferRow14,X
 STA screenBufferRow15,X
 STA screenBufferRow16,X
 STA screenBufferRow17,X
 STA screenBufferRow18,X
 STA screenBufferRow19,X
 STA screenBufferRow20,X
 STA screenBufferRow21,X
 STA screenBufferRow22,X
 STA screenBufferRow23,X

 DEX                    \ Decrement the byte counter in X twice, so we fill
 DEX                    \ every other byte in the buffer

 BPL FillColumnBuffers  \ Loop back until we have filled the buffer from the
                        \ start

 RTS                    \ Return from the subroutine

