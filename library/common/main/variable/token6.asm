\ ******************************************************************************
\
\       Name: token6
\       Type: Variable
\   Category: Text
\    Summary: Text token 6: Print "PRESS ANY KEY" at (64, 100)
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token6

IF _BBC_VERSION

 EQUB 200 + 12          \ Text token 12: Move the graphics cursor to (64, 100)

ELIF _C64_VERSION

 EQUB 200 + 12          \ Text token 12: Move the text cursor to (1, 21)

ENDIF

 EQUB 200 + 17          \ Text token 17: Print "PRESS ANY KEY"

 EQUB &FF               \ End of token

