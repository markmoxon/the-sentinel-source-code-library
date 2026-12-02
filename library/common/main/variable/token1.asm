\ ******************************************************************************
\
\       Name: token1
\       Type: Variable
\   Category: Text
IF _BBC_VERSION
\    Summary: Text token 1: Print 13 spaces at (64, 100), "LANDSCAPE NUMBER?" at
\             (64, 768), switch to text cursor, move text cursor to (5, 27)
ELIF _C64_VERSION
\    Summary: Text token 1: Print 13 spaces at (64, 100), "LANDSCAPE NUMBER?" at
\             (64, 768), switch to text cursor, move text cursor to (5, 21)
ENDIF
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token1

IF _BBC_VERSION

 EQUB 200 + 12          \ Text token 12: Move the graphics cursor to (64, 100)

ELIF _C64_VERSION

 EQUB 200 + 12          \ Text token 12: Move the text cursor to (1, 21)

ENDIF

 EQUB 200 + 15          \ Text token 15: Print five spaces

 EQUB 200 + 15          \ Text token 15: Print five spaces

 EQUB 200 + 16          \ Text token 16: Print three spaces

IF _BBC_VERSION

 EQUB 200 + 7           \ Text token 7: Move the graphics cursor to (64, 768)

ELIF _C64_VERSION

 EQUB 200 + 7           \ Text token 7: Move the text cursor to (1, 2)

ENDIF

 EQUB 200 + 13          \ Text token 13: Print "LANDSCAPE"

 EQUS " NUMBER?"        \ Print " NUMBER?"

 EQUB 4                 \ VDU 4
                        \
                        \ Write text at the text cursor

IF _BBC_VERSION

 EQUB 31, 5, 27         \ VDU 31, 5, 27
                        \
                        \ Move the text cursor to (5, 27)

ELIF _C64_VERSION

 EQUB 31, 5, 21         \ VDU 31, 5, 21
                        \
                        \ Move the text cursor to (5, 21)

ENDIF

 EQUB &FF               \ End of token

