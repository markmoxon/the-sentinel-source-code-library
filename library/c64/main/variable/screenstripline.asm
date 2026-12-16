\ ******************************************************************************
\
\       Name: screenStripLine
\       Type: Variable
\   Category: Graphics
\    Summary: The raster line in the last character row of the current screen
\             strip, which contains a duplicate of the next strip's first row
\
\ ------------------------------------------------------------------------------
\
\ This table is updated by the SetupScreenStrips routine to cater for vertical
\ scrolling of the landscape view; the figures in the following are for an
\ unscrolled landscape.
\
\ ******************************************************************************

.screenStripLine

 EQUB 53                \ The raster line in the middle of the last character
                        \ row in screen strip 0

 EQUB 213               \ The raster line in the middle of the last character
                        \ row in screen strip 1

 EQUB 173               \ The raster line in the middle of the last character
                        \ row in screen strip 2

 EQUB 133               \ The raster line in the middle of the last character
                        \ row in screen strip 3

 EQUB 93                \ The raster line in the middle of the last character
                        \ row in screen strip 4

