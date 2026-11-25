\ ******************************************************************************
\
\       Name: token12
\       Type: Variable
\   Category: Text
\    Summary: Text token 12: Move graphics cursor to (64, 100)
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token12

 EQUB 25, 4             \ VDU 25, 4, 64; 160;
 EQUW 64                \
 EQUW 160               \ Move graphics cursor to absolute position (64, 100)

 EQUB &FF               \ End of token

