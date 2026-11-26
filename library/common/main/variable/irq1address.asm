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

 EQUW &DC93             \ This value is workspace noise and has no meaning

ELIF _C64_VERSION

 EQUW &0000

ENDIF

