\ ******************************************************************************
\
\       Name: secretCodeStash
\       Type: Variable
\   Category: Landscape
\    Summary: A stash for calculated values for each iteration in the
\             CheckSecretCode routine
\  Deep dive: Anti-cracker checks
\
\ ******************************************************************************

.secretCodeStash

IF _BBC_VERSION

 SKIP 0                 \ This variable shares the same memory location as
                        \ screenBufferRow0


ELIF _C64_VERSION

 SKIP 0                 \ This variable shares the same memory location as the
                        \ Entry routine, which is no longer needed once the game
                        \ has started

ENDIF

