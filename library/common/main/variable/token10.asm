\ ******************************************************************************
\
\       Name: token10
\       Type: Variable
\   Category: Text
\    Summary: Text token 10: Configure text to be printed at the graphics cursor
\             and set the background colour to colour 0 (blue)
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token10

 EQUB 5                 \ VDU 5
                        \
                        \ Write text at the graphics cursor rather than the text
                        \ cursor

 EQUB 18, 0, 128        \ VDU 18, 0, 128
                        \
                        \ Set the background colour to colour 0 (blue)

 EQUB &FF               \ End of token

