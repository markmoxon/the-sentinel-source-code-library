\ ******************************************************************************
\
\       Name: token12
\       Type: Variable
\   Category: Text
IF _BBC_VERSION
\    Summary: Text token 12: Move the graphics cursor to (64, 100)
ELIF _C64_VERSION
\    Summary: Text token 12: Move the text cursor to (1, 21)
ENDIF
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token12

IF _BBC_VERSION

 EQUB 25, 4             \ VDU 25, 4, 64; 160;
 EQUW 64                \
 EQUW 160               \ Move the graphics cursor to absolute position
                        \ (64, 100)

ELIF _C64_VERSION

 EQUB 31, 1, 21         \ VDU 31, 1, 21
                        \
                        \ Move the text cursor to (1, 21)

ENDIF

 EQUB &FF               \ End of token

