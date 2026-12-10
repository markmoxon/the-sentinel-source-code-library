\ ******************************************************************************
\
\       Name: UpdateFont
\       Type: Subroutine
\   Category: Setup
\    Summary: Replace four character definitions in the BBC Micro font with new
\             definitions
\
\ ******************************************************************************

.UpdateFont

 LDX #7                 \ Each character definition in the font consists of
                        \ eight bytes, one for each pixel row, so set a byte
                        \ counter in X

.upfn1

 LDA rightArrow,X       \ Set the X-th byte of the close square bracket
 STA closeBracket,X     \ character definition to the X-th byte of the right
                        \ arrow character definition

 LDA hyphen,X           \ Set the X-th byte of the underline character
 STA underline,X        \ definition to the X-th byte of the hyphen character
                        \ definition

 LDA chessBoard,X       \ Set the X-th byte of the open curly bracket character
 STA openCurlyBracket,X \ definition to the X-th byte of the chess board
                        \ character definition ???

 LDA chessBoardEnd,X    \ Set the X-th byte of the vertical bar character
 STA verticalBar,X      \ definition to the X-th byte of the chess board end
                        \ character definition ???

 DEX                    \ Decrement the byte counter

 BPL upfn1              \ Loop back until we have set all eight rows of each
                        \ character definition

 RTS                    \ Return from the subroutine

