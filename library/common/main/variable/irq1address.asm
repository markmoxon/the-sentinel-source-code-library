\ ******************************************************************************
\
\       Name: irq1Address
\       Type: Variable
\   Category: Main game loop
\    Summary: Stores the previous value of IRQ1V before we install our custom
\             IRQ handler
\
\ ******************************************************************************

.irq1Address

IF _BBC_VERSION

 EQUW &DC93             \ This is the address of the default IRQ1 handler in the
                        \ BBC Micro MOS, though this value gets overwritten by
                        \ the current value of IRQ1V in the ConfigureMachine
                        \ routine

ELIF _C64_VERSION

 EQUW &0000

ENDIF

