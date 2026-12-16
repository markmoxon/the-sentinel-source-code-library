\ ******************************************************************************
\
\       Name: UpdateFont
\       Type: Subroutine
\   Category: Setup
\    Summary: Replace four character definitions in the BBC Micro font with new
\             definitions
\
\ ------------------------------------------------------------------------------
\
\ This routine replaces the following characters in the character definitions
\ from the BBC Micro font:
\
\   * The "]" character at ASCII 93 (&5D) is replaced by a right arrow
\
\   * The "_" character at ASCII 95 (&5F) is replaced by a hyphen
\
\   * The "{" character at ASCII 123 (&7B) is replaced by a chequered flag
\
\   * The "|" character at ASCII 124 (&7C) is replaced by a chequered flag end
\     cap
\
\ The last two characters are from Revs and aren't used in this game.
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

 LDA chequeredFlag,X    \ Set the X-th byte of the open curly bracket character
 STA openCurlyBracket,X \ definition to the X-th byte of the chequered flag
                        \ character definition

 LDA chequeredFlagEnd,X \ Set the X-th byte of the vertical bar character
 STA verticalBar,X      \ definition to the X-th byte of the chequered flag end
                        \ cap character definition

 DEX                    \ Decrement the byte counter

 BPL upfn1              \ Loop back until we have set all eight rows of each
                        \ character definition

 RTS                    \ Return from the subroutine

