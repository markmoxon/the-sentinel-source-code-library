\ ******************************************************************************
\
\       Name: iconBuffer
\       Type: Variable
\   Category: Graphics
\    Summary: The icon screen buffer, which is used to buffer the energy icon
\             and scanner row before writing to screen memory
\  Deep dive: Screen buffers
\
\ ******************************************************************************

.iconBuffer

 SKIP 0                 \ This variable shares the same memory location as
                        \ xPolygonLeft

