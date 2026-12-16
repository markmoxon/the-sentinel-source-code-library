\ ******************************************************************************
\
\       Name: screenStripLine
\       Type: Variable
\   Category: Graphics
\    Summary: The raster line of the start of the next screen strip, as we work
\             through the strips in reverse numerical order (4, 3, 2, 1, 0)
\
\ ******************************************************************************

.screenStripLine

 EQUB 53                \ Screen strip 4 starts at raster line 53

 EQUB 213               \ Screen strip 0 starts at raster line 213

 EQUB 173               \ Screen strip 1 starts at raster line 173

 EQUB 133               \ Screen strip 2 starts at raster line 133

 EQUB 93                \ Screen strip 3 starts at raster line 93

