\ ******************************************************************************
\
\       Name: ResetTilesObjects
\       Type: Subroutine
\   Category: Main title loop
\    Summary: Reset the tile visibility table and deallocate all object numbers
\  Deep dive: Seed number generation
\
\ ******************************************************************************

.ResetTilesObjects

IF _C64_VERSION

 LDA #%00000000         \ Switch to the multicolour bitmap screen mode that we
 JSR SetScreenMode      \ use for the title screens

ENDIF

                        \ We now set the following variable block to %11111111
                        \ to indicate that all tiles are visible:
                        \
                        \   * tileVisibility to tileVisibility+127
                        \
                        \ and the following variable block to %10000000 to
                        \ deallocate all the object numbers:
                        \
                        \   * objectFlags to objectFlags+63

 LDX #63                \ Set X to use as a byte counter to run from 63 to 0,
                        \ so we can initialise the 64-byte objectFlags table and
                        \ the 128-byte tileVisibility table

.resv1

 LDA #%11111111         \ Set the X-th and X+64-th bytes of tileVisibility to
 STA tileVisibility,X   \ all set bits, to indicate visible tiles
 STA tileVisibility+64,X

 LDA #%10000000         \ Set bit 7 of the X-th byte of objectFlags, to denote
 STA objectFlags,X      \ that object #X is not allocated to an object

 DEX                    \ Decrement the byte counter

 BPL resv1              \ Loop back until we have processed X from &3F to 0

 INC seedNumberLFSR+2   \ Set bit 16 of the five-byte linear feedback shift
                        \ register in seedNumberLFSR(4 3 2 1 0), as we need a
                        \ non-zero element for the seed number generator to
                        \ work (as otherwise the EOR feedback will not affect
                        \ the contents of the shift register and it won't start
                        \ generating non-zero numbers)

 JSR SetColumnBufferMax \ Call SetColumnBufferMax to set the maximum and minimum
                        \ pitch angles for the column buffer

IF _C64_VERSION

 LDA #%00000000         \ Clear bits 0 to 7 of VIC register &15 to disable all
 STA VIC+&15            \ eight sprites

ENDIF

 RTS                    \ Return from the subroutine

