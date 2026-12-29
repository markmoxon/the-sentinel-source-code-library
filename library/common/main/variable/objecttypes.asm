\ ******************************************************************************
\
\       Name: objectTypes
\       Type: Variable
\   Category: 3D objects
\    Summary: The object types table for up to 64 objects
\  Deep dive: Object management
\             3D object definitions
\
\ ------------------------------------------------------------------------------
\
\ The different object types are as follows:
\
\   * 0 = Robot (one of which is the player)
\
\   * 1 = Sentry
\
\   * 2 = Tree
\
\   * 3 = Boulder
\
\   * 4 = Meanie
\
\   * 5 = The Sentinel
\
\   * 6 = The Sentinel's tower
\
\ ******************************************************************************

.objectTypes

 EQUB &00, &06, &00, &00, &00, &00, &00, &00    \ These values are workspace
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ noise left over from the
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ assembly process
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &09

