\ ******************************************************************************
\
\       Name: xPolygonPointLo
\       Type: Variable
\   Category: Drawing polygons
\    Summary: Pixel x-coordinates for all the points in the polygon that we are
\             currently drawing (low bytes)
\  Deep dive: Drawing filled polygons
\
\ ******************************************************************************

.xPolygonPointLo

IF _BBC_VERSION

 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ These values are workspace
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ noise left over from the
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ assembly process
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &FF, &FF, &FF, &FF, &FF, &7F, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &7E, &7B, &79, &7C, &7E, &7B, &79, &7C
 EQUB &B2, &B9, &B2, &A4, &A7, &A8, &A3, &9A
 EQUB &9C, &A5, &9F, &99, &97, &AC, &9E, &9A
 EQUB &A2, &9A, &A1, &9D, &9F, &A3, &00, &00

ELIF _C64_VERSION

 EQUB &85, &32, &A5, &43, &85, &31, &4C, &59    \ These values are workspace
 EQUB &A6, &00, &15, &2D, &76, &65, &20, &72    \ noise left over from the
 EQUB &6F, &6F, &74, &00, &20, &FA, &92, &20    \ assembly process
 EQUB &DA, &A1, &F0, &2A, &30, &EB, &20, &85    \
 EQUB &A3, &A5, &30, &4A, &69, &40, &85, &30    \ They actually contain part of
 EQUB &A9, &05, &85, &4A, &20, &ED, &A7, &20    \ the BBC Micro BASIC II ROM,
 EQUB &8D, &A3, &A9, &6C, &85, &4B, &20, &AD    \ from address &A7A0 to &A7FF
 EQUB &A6, &A9, &71, &85, &4B, &20, &00, &A5
 EQUB &C6, &30, &C6, &4A, &D0, &E9, &A9, &FF
 EQUB &60, &A9, &7B, &D0, &0A, &A9, &71, &D0
 EQUB &06, &A9, &76, &D0, &02, &A9, &6C, &85
 EQUB &4B, &A9, &04, &85, &4C, &60, &20, &FA

ENDIF

