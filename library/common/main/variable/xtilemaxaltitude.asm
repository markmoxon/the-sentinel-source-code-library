\ ******************************************************************************
\
\       Name: xTileMaxAltitude
\       Type: Variable
\   Category: Landscape
\    Summary: The tile x-coordinate of the highest tile within each 4x4 block of
\             tiles
\  Deep dive: Adding enemies and trees to the landscape
\             Source code clues hidden in the game binary
\
\ ------------------------------------------------------------------------------
\
\ This table stores the tile x-coordinate of the highest tile within each 4x4
\ block of tiles in the landscape. It is only used while the landscape is being
\ generated and the allocated memory is reused during gameplay.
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
\ ******************************************************************************

.xTileMaxAltitude

IF _BBC_VERSION

 EQUB &42, &43, &23, &31, &3A, &53, &54, &41    \ These values are workspace
 EQUB &20, &45, &4E, &45, &52, &47, &59, &0D    \ noise left over from the
 EQUB &14, &D2, &12, &20, &20, &20, &20, &20    \ assembly process
 EQUB &20, &4A, &53, &52, &20, &45, &44, &49    \
 EQUB &53, &0D, &14, &DC, &18, &20, &20, &20    \ They actually contain snippets
 EQUB &20, &20, &20, &4C, &44, &41, &23, &35    \ of the original source code
 EQUB &3A, &4A, &53, &52, &20, &56, &49, &50
 EQUB &4F, &0D, &14, &E6, &16, &20, &20, &20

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

