\ ******************************************************************************
\
\       Name: zObject
\       Type: Variable
\   Category: 3D objects
\    Summary: The z-coordinates in 3D space for the 3D objects
\  Deep dive: Object management
\
\ ******************************************************************************

.zObject

 EQUB &00, &07, &00, &00, &00, &00, &00, &00    \ These values are workspace
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ noise left over from the
 EQUB &BF, &00, &00, &00, &00, &00, &00, &00    \ assembly process
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &07

