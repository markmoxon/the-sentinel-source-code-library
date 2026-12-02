\ ******************************************************************************
\
\       Name: token7
\       Type: Variable
\   Category: Text
IF _BBC_VERSION
\    Summary: Text token 7: Move the graphics cursor to (64, 768)
ELIF _C64_VERSION
\    Summary: Text token 7: Move the text cursor to (1, 2)
ENDIF
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token7

IF _BBC_VERSION

 EQUB 25, 4             \ VDU 25, 4, 64; 768;
 EQUW 64                \
 EQUW 768               \ Move the graphics cursor to absolute position
                        \ (64, 768)

ELIF _C64_VERSION

 EQUB 31, 1, 2          \ VDU 31, 1, 2
                        \
                        \ Move the text cursor to (1, 2)

ENDIF

 EQUB &FF               \ End of token

