\ ******************************************************************************
\
\       Name: token8
\       Type: Variable
\   Category: Text
IF _BBC_VERSION
\    Summary: Text token 8: Move the graphics cursor to (192, 704)
ELIF _C64_VERSION
\    Summary: Text token 8: Move the text cursor to (3, 4)
ENDIF
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token8

IF _BBC_VERSION

 EQUB 25, 4             \ VDU 25, 4, 192; 704;
 EQUW 192               \
 EQUW 704               \ Move the graphics cursor to absolute position
                        \ (192, 704)

ELIF _C64_VERSION

 EQUB 31, 3, 4          \ VDU 31, 3, 4
                        \
                        \ Move the text cursor to (3, 4)

ENDIF

 EQUB &FF               \ End of token

