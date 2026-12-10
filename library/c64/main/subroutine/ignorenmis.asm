\ ******************************************************************************
\
\       Name: IgnoreNMIs
\       Type: Subroutine
\   Category: Setup
\    Summary: Acknowledge all interrupts from the CIA2 chip
\
\ ******************************************************************************

.IgnoreNMIs

 PHA                    \ Store A on the stack so we can preserve it across
                        \ calls to the interrupt handler

 LDA CIA2+&0D           \ Read from register &0D of CIA2 to acknowledge any
                        \ interrupts and clear them

 PLA                    \ Retrieve the value of A we stored on the stack at the
                        \ start of the interrupt routine, so it is preserved

 RTI                    \ Return from the interrupt handler

