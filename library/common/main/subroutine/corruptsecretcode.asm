\ ******************************************************************************
\
\       Name: CorruptSecretCode
\       Type: Subroutine
\   Category: Cracker protection
\    Summary: Corrupt the generation process for the landscape's secret code by
\             fetching one more seed number than necessary
\  Deep dive: The landscape secret code
\             Anti-cracker checks
\
\ ******************************************************************************

.CorruptSecretCode

 BCC GetNextSeedNumber  \ We only jump here with the C flag clear, so this
                        \ generates the next number from the landscape's
                        \ sequence of seed numbers, thus corrupting the
                        \ generation of the landscape's secret code
                        \
                        \ We then return to the caller using a tail call, so the
                        \ player doesn't know anything has gone wrong

