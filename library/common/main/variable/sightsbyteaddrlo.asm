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

 EQUB &00, &00          \ These values are workspace noise and have no meaning
 EQUB &00, &00
 EQUB &00, &FF
 EQUB &FF, &FF
 EQUB &FF, &FF
 EQUB &FF, &FF

