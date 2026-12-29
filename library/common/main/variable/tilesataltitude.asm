\ ******************************************************************************
\
\       Name: tilesAtAltitude
\       Type: Variable
\   Category: Landscape
\    Summary: Storage for tile blocks at specific altitudes for placing enemies
\             on the landscape
\  Deep dive: Source code clues hidden in the game binary
\
\ ------------------------------------------------------------------------------
\
\ This table stores the altitude of 4x4 tile blocks at specific altitudes, for
\ use when placing enemies on the landscape. It is only used while the landscape
\ is being generated and the allocated memory is reused during gameplay.
\
\ ******************************************************************************

.tilesAtAltitude

IF _BBC_VERSION

 EQUB &41, &3A, &53, &54, &41, &20, &4D, &45    \ These values are workspace
 EQUB &41, &4E, &59, &2C, &58, &20, &0D, &14    \ noise left over from the
 EQUB &64, &05, &20, &0D, &14, &6E, &1C, &20    \ assembly process
 EQUB &20, &20, &20, &20, &20, &4C, &44, &41    \
 EQUB &23, &34, &3A, &53, &54, &41, &20, &4F    \ They actually contain snippets
 EQUB &42, &54, &59, &50, &45, &2C, &59, &0D    \ of the original source code
 EQUB &14, &78, &23, &20, &20, &20, &20, &20
 EQUB &20, &4C, &44, &41, &23, &31, &30, &34

ELIF _C64_VERSION

 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These values are workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise left over from the
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ assembly process
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF

ENDIF

