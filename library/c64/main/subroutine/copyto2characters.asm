\ ******************************************************************************
\
\       Name: CopyTo2Characters
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Copy a specified number of eight-byte character blocks into two
\             different character sets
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
\   toAddr(1 0)         The first destination address to which we copy the
\                       eight-byte character block
\
\   toAddr2(1 0)        The second destination address to which we copy the
\                       eight-byte character block
\
\ ******************************************************************************

.CopyTo2Characters

 LDA (fromAddr),Y       \ Copy byte #Y of fromAddr(1 0) to toAddr(1 0) and
 STA (toAddr),Y         \ toAddr2(1 0)
 STA (toAddr2),Y

 INY                    \ Copy byte #Y+1 of fromAddr(1 0) to toAddr(1 0) and
 LDA (fromAddr),Y       \ toAddr2(1 0)
 STA (toAddr),Y
 STA (toAddr2),Y

 INY                    \ Copy byte #Y+2 of fromAddr(1 0) to toAddr(1 0) and
 LDA (fromAddr),Y       \ toAddr2(1 0)
 STA (toAddr),Y
 STA (toAddr2),Y

 INY                    \ Copy byte #Y+3 of fromAddr(1 0) to toAddr(1 0) and
 LDA (fromAddr),Y       \ toAddr2(1 0)
 STA (toAddr),Y
 STA (toAddr2),Y

 INY                    \ Copy byte #Y+4 of fromAddr(1 0) to toAddr(1 0) and
 LDA (fromAddr),Y       \ toAddr2(1 0)
 STA (toAddr),Y
 STA (toAddr2),Y

 INY                    \ Copy byte #Y+5 of fromAddr(1 0) to toAddr(1 0) and
 LDA (fromAddr),Y       \ toAddr2(1 0)
 STA (toAddr),Y
 STA (toAddr2),Y

 INY                    \ Copy byte #Y+6 of fromAddr(1 0) to toAddr(1 0) and
 LDA (fromAddr),Y       \ toAddr2(1 0)
 STA (toAddr),Y
 STA (toAddr2),Y

 INY                    \ Copy byte #Y+7 of fromAddr(1 0) to toAddr(1 0) and
 LDA (fromAddr),Y       \ toAddr2(1 0)
 STA (toAddr),Y
 STA (toAddr2),Y

 INY                    \ Increment Y to point to byte #Y+7 of fromAddr(1 0),
                        \ which is the address of the next character block after
                        \ the one we just copied

 BNE copt1              \ If Y is non-zero then skip the next three instructions

 INC fromAddr+1         \ We just incremented Y to zero, which means we have
 INC toAddr+1           \ copied a whole page of bytes (as we start the copying
 INC toAddr2+1          \ process in ShowBufferRow with Y = 0), so increment the
                        \ high bytes of fromAddr(1 0), toAddr(1 0) and
                        \ toAddr2(1 0) to point to the next page in memory

.copt1

 DEX                    \ Decrement the number of character blocks we want to
                        \ copy in X

 BNE CopyTo2Characters  \ Loop back to copy another character block until we
                        \ have copied X of them

 RTS                    \ Return from the subroutine

