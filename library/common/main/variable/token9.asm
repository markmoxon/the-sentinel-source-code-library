\ ******************************************************************************
\
\       Name: token9
\       Type: Variable
\   Category: Text
IF _BBC_VERSION
\    Summary: Text token 9: Move the graphics cursor to (192, 64)
ELIF _C64_VERSION
\    Summary: Text token 9: Move the text cursor to (3, 24)
ENDIF
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token9

IF _BBC_VERSION

 EQUB 25, 4             \ VDU 25, 4, 192; 64;
 EQUW 192               \
 EQUW 64                \ Move the graphics cursor to absolute position
                        \ (192, 64)

ELIF _C64_VERSION

 EQUB 31, 3, 24         \ VDU 31, 3, 24
                        \
                        \ Move the text cursor to (3, 24)

ENDIF

 EQUB &FF               \ End of token

