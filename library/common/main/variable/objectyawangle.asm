\ ******************************************************************************
\
\       Name: objectYawAngle
\       Type: Variable
\   Category: 3D objects
\    Summary: The yaw angle for each 3D object (i.e. the horizontal direction in
\             which they are facing)
\  Deep dive: Pitch and yaw angles
\             Object management
\
\ ******************************************************************************

.objectYawAngle

 EQUB &00, &CE, &F8, &00, &00, &00, &00, &00    \ These values are workspace
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ noise and have no meaning
 EQUB &12, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &80

