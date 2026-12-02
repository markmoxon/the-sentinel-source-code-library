\ ******************************************************************************
\
\       Name: xPolygonLeft
\       Type: Variable
\   Category: Drawing polygons
\    Summary: The pixel x-coordinate of the left edge of each pixel line in the
\             polygon being drawn
\  Deep dive: Drawing filled polygons
\
\ ******************************************************************************

.xPolygonLeft

IF _BBC_VERSION

 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00

ELIF _C64_VERSION

 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These values are workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise and have no meaning
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF

ENDIF


