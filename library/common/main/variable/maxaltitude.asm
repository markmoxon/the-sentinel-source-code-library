\ ******************************************************************************
\
\       Name: maxAltitude
\       Type: Variable
\   Category: Landscape
\    Summary: The maximum tile altitude for each 4x4 block of tiles
\  Deep dive: Adding enemies and trees to the landscape
\             Source code clues hidden in the game binary
\
\ ------------------------------------------------------------------------------
\
\ This table stores the altitude of the highest tile in each 4x4 block of tiles
\ in the landscape. It is only used while the landscape is being generated and
\ the allocated memory is reused during gameplay.
\
\ The table is laid out with one byte for each 4x4 block, starting in the
\ front-left corner of the landscape at tile coordinate (0, 0), and moving along
\ the front row from left to right, and then moving back by four tiles and
\ moving that row from left to right, until we reach the rear row of 4x4 blocks.
\
\ The rear row and rightmost column of blocks are one tile smaller, so they are
\ 4x3-tile and 3x4-tile blocks, with the far-right block being 3x3 tiles.
\
\ You can picture this as partitioning the 31x31-tile landscape into an 8x8
\ chess board, where each square on the chess board is made up of a 4x4 block of
\ landscape tiles (and with smaller squares along the right and rear edges).
\
\ The blocks of memory either side of maxAltitude are included as they are
\ zeroed when adding enemies to the landscape, and including them means we don't
\ have to worry about the zeroing process leaking into neighbouring variable
\ when placing enemies near the edges of the landscape.
\
\ ******************************************************************************

IF _BBC_VERSION

 EQUB &AA, &14, &2E, &54, &41, &4B, &45, &20    \ These values are workspace
 EQUB &4C, &44, &58, &20, &50, &45, &52, &53    \ noise left over from the
                                                \ assembly process

ELIF _C64_VERSION

 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ These values are workspace
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ noise left over from the
                                                \ assembly process

ENDIF

.maxAltitude

IF _BBC_VERSION

 EQUB &4F, &4E, &0D, &14, &B4, &22, &20, &20    \ These values are workspace
 EQUB &20, &20, &20, &20, &43, &50, &58, &20    \ noise left over from the
 EQUB &50, &4C, &41, &59, &45, &52, &49, &4E    \ assembly process
 EQUB &44, &45, &58, &3A, &42, &4E, &45, &20    \
 EQUB &74, &61, &6B, &31, &0D, &14, &BE, &1D    \ They actually contain snippets
 EQUB &20, &20, &20, &20, &20, &20, &4C, &44    \ of the original source code
 EQUB &41, &20, &45, &4E, &45, &52, &47, &59
 EQUB &3A, &42, &45, &51, &20, &74, &61, &6B

ELIF _C64_VERSION

 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ These values are workspace
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ noise left over from the
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ assembly process
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00

ENDIF

