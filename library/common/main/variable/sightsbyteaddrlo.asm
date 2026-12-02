\ ******************************************************************************
\
\       Name: sightsByteAddrLo
\       Type: Variable
\   Category: Sights
\    Summary: The screen addresses of the bytes in the sights pixel byte stash,
\             to which they can be restored to remove the sights (low byte)
\  Deep dive: The crosshair sights
\
\ ******************************************************************************

.sightsByteAddrLo

IF _BBC_VERSION

 EQUB &00, &00          \ These values are workspace noise and have no meaning
 EQUB &00, &00
 EQUB &00, &FF
 EQUB &FF, &FF
 EQUB &FF, &FF
 EQUB &FF, &FF

ELIF _C64_VERSION

 EQUB &00, &00          \ These values are workspace noise and have no meaning
 EQUB &00, &00
 EQUB &00, &04
 EQUB &E5, &2A
 EQUB &85, &2A
 EQUB &C8, &B1

ENDIF

