\ ******************************************************************************
\
\       Name: rasterLines
\       Type: Variable
\   Category: Graphics
\    Summary: The five raster lines where we change the character set in the
\             interrupt handler to support five strips of character graphics
\
\ ------------------------------------------------------------------------------
\
\ This table is updated by the SetupRasterLines routine to cater for vertical
\ scrolling of the landscape view; the figures in the following are for an
\ unscrolled landscape.
\
\ ******************************************************************************

.rasterLines

 EQUB 53                \ The raster line where we need to change character set
                        \ within screen strip 0

 EQUB 213               \ The raster line where we need to change character set
                        \ within screen strip 1

 EQUB 173               \ The raster line where we need to change character set
                        \ within screen strip 2

 EQUB 133               \ The raster line where we need to change character set
                        \ within screen strip 3

 EQUB 93                \ The raster line where we need to change character set
                        \ within screen strip 4

