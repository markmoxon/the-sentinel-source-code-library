\ ******************************************************************************
\
\       Name: buffersOrigin
\       Type: Variable
\   Category: Screen buffer
\    Summary: The offset to add to yaw angles for each screen buffer to convert
\             from the origin in the buffer centre to the origin on the left
\  Deep dive: Screen buffers
\
\ ******************************************************************************

.buffersOrigin

 EQUB 10                \ Left row buffer

 EQUB 2                 \ Right row buffer

 EQUB 12                \ Column buffer

