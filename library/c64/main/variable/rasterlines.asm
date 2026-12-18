\ ******************************************************************************
\
\       Name: rasterLines
\       Type: Variable
\   Category: Graphics
\    Summary: The five raster lines where we switch the character set in the
\             interrupt handler to support the scrolling landscape view
\
\ ------------------------------------------------------------------------------
\
\ This table is updated by the SetupRasterLines routine to cater for vertical
\ scrolling of the landscape view; the figures in the following are for an
\ unscrolled landscape.
\
\ ******************************************************************************

.rasterLines

 EQUB 53                \ The raster line where we switch to the next set after
                        \ character set 0 (i.e. to character set 4)

 EQUB 213               \ The raster line where we switch to the next set after
                        \ character set 1 (i.e. to character set 0)

 EQUB 173               \ The raster line where we switch to the next set after
                        \ character set 2 (i.e. to character set 1)

 EQUB 133               \ The raster line where we switch to the next set after
                        \ character set 3 (i.e. to character set 2)

 EQUB 93                \ The raster line where we switch to the next set after
                        \ character set 4 (i.e. to character set 3)

