\ ******************************************************************************
\
\       Name: token8
\       Type: Variable
\   Category: Text
\    Summary: Text token 8: Move the graphics cursor to (192, 704)
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token8

 EQUB 25, 4             \ VDU 25, 4, 192; 704;
 EQUW 192               \
 EQUW 704               \ Move graphics cursor to absolute position (192, 704)

 EQUB &FF               \ End of token

