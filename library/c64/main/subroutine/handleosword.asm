\ ******************************************************************************
\
\       Name: HandleOSWORD
\       Type: Subroutine
\   Category: Text
\    Summary: Implement the BBC Micro operating system's OSWORD call to read a
\             character definition or make a sound
\
\ ------------------------------------------------------------------------------
\
\ Arguments
\
\   A                   The OSWORD number (7 or 10)
\
\   (Y X)               The address of the OSWORD parameter block
\
\ ******************************************************************************

.HandleOSWORD

 CMP #10                \ If A = 10 then jump to HandleOSWORD10 to implement an
 BEQ HandleOSWORD10     \ OSWORD 10 command (read a character definition)

 CMP #7                 \ If A = 7 then jump to HandleOSWORD7 to implement an
 BEQ HandleOSWORD7      \ OSWORD 7 command (make a sound)

                        \ Only OSBYTEs 7 and 10 are implemented; all others are
                        \ ignored

 RTS                    \ Return from the subroutine

