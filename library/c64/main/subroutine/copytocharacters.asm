\ ******************************************************************************
\
\       Name: CopyToCharacters
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Copy a specified number of eight-byte character blocks into a
\             character set
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   X                   The number of character blocks to copy
\
\   Y                   The offset into fromAddr(1 0) from which to copy the
\                       eight-byte character blocks
\
\   fromAddr(1 0)       The source address from which we copy the eight-byte
\                       character block
\
\   toAddr(1 0)         The destination address to which we copy the eight-byte
\                       character block
\
\ ******************************************************************************

.CopyToCharacters

 LDA (fromAddr),Y       \ Copy byte #Y of fromAddr(1 0) to toAddr(1 0)
 STA (toAddr),Y

 INY                    \ Copy byte #Y+1 of fromAddr(1 0) to toAddr(1 0)
 LDA (fromAddr),Y
 STA (toAddr),Y

 INY                    \ Copy byte #Y+2 of fromAddr(1 0) to toAddr(1 0)
 LDA (fromAddr),Y
 STA (toAddr),Y

 INY                    \ Copy byte #Y+3 of fromAddr(1 0) to toAddr(1 0)
 LDA (fromAddr),Y
 STA (toAddr),Y

 INY                    \ Copy byte #Y+4 of fromAddr(1 0) to toAddr(1 0)
 LDA (fromAddr),Y
 STA (toAddr),Y

 INY                    \ Copy byte #Y+5 of fromAddr(1 0) to toAddr(1 0)
 LDA (fromAddr),Y
 STA (toAddr),Y

 INY                    \ Copy byte #Y+6 of fromAddr(1 0) to toAddr(1 0)
 LDA (fromAddr),Y
 STA (toAddr),Y

 INY                    \ Copy byte #Y+7 of fromAddr(1 0) to toAddr(1 0)
 LDA (fromAddr),Y
 STA (toAddr),Y

 INY                    \ Increment Y to point to byte #Y+7 of fromAddr(1 0),
                        \ which is the address of the next character block after
                        \ the one we just copied

 BNE copy1              \ If Y is non-zero then skip the next two instructions

 INC fromAddr+1         \ We just incremented Y to zero, which means we have
 INC toAddr+1           \ copied a whole page of bytes (as we start the copying
                        \ process in ShowBufferRow with Y = 0), so increment the
                        \ high bytes of fromAddr(1 0) and toAddr(1 0) to point
                        \ to the next page in memory

.copy1

 DEX                    \ Decrement the number of character blocks we want to
                        \ copy in X

 BNE CopyToCharacters   \ Loop back to copy another character block until we
                        \ have copied X of them

 RTS                    \ Return from the subroutine

