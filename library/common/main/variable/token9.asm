\ ******************************************************************************
\
\       Name: token9
\       Type: Variable
\   Category: Text
\    Summary: Text token 9: Move the graphics cursor to (192, 64)
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token9

 EQUB 25, 4             \ VDU 25, 4, 192; 64;
 EQUW 192               \
 EQUW 64                \ Move graphics cursor to absolute position (192, 64)

 EQUB &FF               \ End of token

