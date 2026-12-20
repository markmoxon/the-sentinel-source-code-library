\ ******************************************************************************
\
\       Name: ReadCharacter
\       Type: Subroutine
\   Category: Keyboard
\    Summary: Read a character from the currently selected input stream
\
\ ------------------------------------------------------------------------------
\
\ Returns:
\
\   A                   The character read from the input stream, in ASCII
\
\ ******************************************************************************

.ReadCharacter

 JSR OSRDCH             \ Read a character from the currently selected input
                        \ stream into A

 BCC read1              \ If the C flag is clear then the call to OSRDCH read a
                        \ valid character, so jump to read1 to return from the
                        \ subroutine

 CMP #27                \ If the character read is not ESCAPE, jump to read1 to
 BNE read1              \ return from the subroutine

                        \ If we get here then we have an ESCAPE condition, so we
                        \ need to acknowledge it and try again

 TYA                    \ Store Y on the stack to we can preserve it through the
 PHA                    \ call to OSBYTE

IF _BBC_VERSION

 LDA #126               \ Call OSBYTE with A = 126 to acknowledge the ESCAPE
 JSR OSBYTE             \ condition

ELIF _C64_VERSION

 LDA #126               \ Call OSBYTE with A = 126 to acknowledge the ESCAPE
 JSR OSBYTE             \ condition (this has no effect as the HandleOSBYTE
                        \ routine does nothing when A = 126)

ENDIF

 PLA                    \ Retrieve Y from the stack
 TAY

 JMP ReadCharacter      \ Loop back to read another character

.read1

 RTS                    \ Return from the subroutine

