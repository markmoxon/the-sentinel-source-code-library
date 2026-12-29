\ ******************************************************************************
\
\       Name: yObjectLo
\       Type: Variable
\   Category: 3D objects
\    Summary: The y-coordinates in 3D space for the 3D objects (low byte)
\  Deep dive: Object management
\
\ ------------------------------------------------------------------------------
\
\ The y-coordinate (i.e. the altitude) of each object is stored as a 16-bit
\ number of the form yObject(Hi Lo). The low byte is effectively a fractional
\ part, as a y-coordinate of (1 0) is the same magnitude as an x-coordinate or
\ z-coordinate of 1.
\
\ A full coordinate in the 3D space is therefore in the form:
\
\   (xObject, yObject(Hi Lo), zObject)
\
\ ******************************************************************************

.yObjectLo

 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ These values are workspace
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ noise left over from the
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ assembly process
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &E0

