\ ******************************************************************************
\
\       Name: HandleOSBYTE129
\       Type: Subroutine
\   Category: Keyboard
\    Summary: Implement OSBYTE 129, which scans the keyboard for a specific key
\             press
\
\ ******************************************************************************

.HandleOSBYTE129

 JMP ScanForSpecificKey \ Jump to ScanForSpecificKey to scan the keyboard for a
                        \ specific key press, returning from the subroutine
                        \ using a tail call

