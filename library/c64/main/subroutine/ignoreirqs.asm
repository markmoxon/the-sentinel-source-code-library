\ ******************************************************************************
\
\       Name: IgnoreIRQs
\       Type: Subroutine
\   Category: Setup
\    Summary: Acknowledge all interrupts from the CIA1, CIA2 and VIC chips
\
\ ******************************************************************************

.IgnoreIRQs

 SEI                    \ Disable interrupts so the following process isn't
                        \ interrupted by another interrupt

 PHA                    \ Store A on the stack so we can preserve it across
                        \ calls to the interrupt handler

 CLD                    \ Clear the D flag to switch arithmetic to normal, in
                        \ case the interrupt was triggered during any BCD
                        \ calculations

 LDA CIA1+&0D           \ Read from register &0D of CIA1 to acknowledge any
                        \ interrupts and clear them

 LDA CIA2+&0D           \ Read from register &0D of CIA2 to acknowledge any
                        \ interrupts and clear them

 LDA VIC+&19            \ If bit 7 of VIC register &19 is clear then there are
 BPL igno1              \ no VIC interrupts to acknowledge, so jump to irqh1 to
                        \ return from the interrupt handler

 LDA #%11111111         \ Write a set bit to every bit of VIC register &19 to
 STA VIC+&19            \ acknowledge all VIC interrupts

.igno1

 PLA                    \ Retrieve the value of A we stored on the stack at the
                        \ start of the interrupt routine, so it is preserved

 RTI                    \ Return from the interrupt handler

