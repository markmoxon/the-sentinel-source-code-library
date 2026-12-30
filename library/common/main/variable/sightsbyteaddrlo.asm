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

 EQUB &00, &00          \ These values are workspace noise left over from the
 EQUB &00, &00          \ assembly process
 EQUB &00, &FF
 EQUB &FF, &FF
 EQUB &FF, &FF
 EQUB &FF, &FF

ELIF _C64_VERSION

 EQUB &00, &00          \ These values are workspace noise left over from the
 EQUB &00, &00          \ assembly process
 EQUB &00, &04          \
 EQUB &E5, &2A          \ They actually contain part of the BBC Micro BASIC II
 EQUB &85, &2A          \ ROM, from address &9CC6 to &9CCC
 EQUB &C8, &B1

ENDIF

