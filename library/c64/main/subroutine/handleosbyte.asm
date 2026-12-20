\ ******************************************************************************
\
\       Name: HandleOSBYTE
\       Type: Subroutine
\   Category: Sound
\    Summary: Implement the operating system's OSBYTE call to flush a sound
\             buffer or scan the keyboard for a specific key press
\
\ ------------------------------------------------------------------------------
\
\ Arguments
\
\   A                   The OSBYTE number (21 or 129)
\
\   X                   The argument:
\
\                         * For OSBYTE 21, the number of the sound buffer to
\                           flush
\
\                         * For OSBYTE 129, the number of the key to check
\
\ ******************************************************************************

.HandleOSBYTE

 CMP #129               \ If A = 129 then jump to HandleOSBYTE129 to implement
 BEQ HandleOSBYTE129    \ an OSBYTE 129 command (scan the keyboard for a
                        \ specific key press)

 CMP #21                \ If A = 21 then jump to HandleOSBYTE21 to implement an
 BEQ HandleOSBYTE21     \ OSBYTE 21 command (flush sound buffer X)

                        \ Only OSBYTEs 21 and 129 are implemented; all others
                        \ are ignored (e.g. the call to OSBYTE 126 has no effect
                        \ in the ReadCharacter routine)

 RTS                    \ Return from the subroutine

