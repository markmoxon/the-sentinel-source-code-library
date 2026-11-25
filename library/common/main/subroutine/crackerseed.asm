\ ******************************************************************************
\
\       Name: CrackerSeed
\       Type: Subroutine
\   Category: Cracker protection
\    Summary: Obfuscated storage for the high byte of the landscape number as
\             part of the anti-cracker code
\  Deep dive: Anti-cracker checks
\
\ ******************************************************************************

.CrackerSeed

 LDA #0                 \ This instruction is never run but the operand is used
                        \ to hide data as part of the anti-cracker code

