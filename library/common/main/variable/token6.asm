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

 EQUB 200 + 12          \ Text token 12: Move graphics cursor to (64, 100)

 EQUB 200 + 17          \ Text token 17: Print "PRESS ANY KEY"

 EQUB &FF               \ End of token

