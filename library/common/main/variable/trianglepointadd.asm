\ ******************************************************************************
\
\       Name: trianglePointAdd
\       Type: Variable
\   Category: Drawing polygons
\    Summary: The value to add to the second point number to get the third point
\             number when drawing a tile face as two triangles
\
\ ******************************************************************************

.trianglePointAdd

 EQUB 1                 \ Add when triangleStartPoint = 0 and we are drawing the
                        \ first of the two triangles

 EQUB 32 + 1            \ Add when triangleStartPoint = 1 and we are drawing the
                        \ first of the two triangles

 EQUB -1                \ Add when triangleStartPoint = 0 and we are drawing the
                        \ second of the two triangles

 EQUB 32 - 1            \ Add when triangleStartPoint = 1 and we are drawing the
                        \ second of the two triangles

