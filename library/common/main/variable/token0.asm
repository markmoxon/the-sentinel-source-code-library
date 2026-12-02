\ ******************************************************************************
\
\       Name: token0
\       Type: Variable
\   Category: Text
\    Summary: Text token 0: Background colour blue, print "PRESS ANY KEY" at
\             (64, 100), set text background to black
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token0

 EQUB 200 + 10          \ Text token 10: Configure text to be printed at the
                        \ graphics cursor and set the background colour to
                        \ colour 0 (blue)

IF _BBC_VERSION

 EQUB 200 + 12          \ Text token 12: Move the graphics cursor to (64, 100)

ELIF _C64_VERSION

 EQUB 200 + 12          \ Text token 12: Move the text cursor to (1, 21)

ENDIF

 EQUB 200 + 17          \ Text token 17: Print "PRESS ANY KEY"

 EQUB 17, 129           \ VDU 17, 129
                        \
                        \ Set text background to colour 1 (black)

 EQUB &FF               \ End of token

