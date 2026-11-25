\ ******************************************************************************
\
\       Name: token7
\       Type: Variable
\   Category: Text
\    Summary: Text token 7: Move the graphics cursor to (64, 768)
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token7

 EQUB 25, 4             \ VDU 25, 4, 64; 768;
 EQUW 64                \
 EQUW 768               \ Move graphics cursor to absolute position (64, 768)

 EQUB &FF               \ End of token

