\ ******************************************************************************
\
\       Name: token3
\       Type: Variable
\   Category: Text
\    Summary: Text token 3: Background colour blue, print "WRONG SECRET CODE" at
\             (64, 768), "PRESS ANY KEY" at (64, 100), set black text background
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token3

 EQUB 200 + 10          \ Text token 10: Configure text to be printed at the
                        \ graphics cursor and set the background colour to
                        \ colour 0 (blue)

IF _BBC_VERSION

 EQUB 200 + 7           \ Text token 7: Move the graphics cursor to (64, 768)

ELIF _C64_VERSION

 EQUB 200 + 7           \ Text token 7: Move the text cursor to (1, 2)

ENDIF

 EQUS "WRONG SECRET "   \ Print "WRONG SECRET CODE"
 EQUS "CODE"

 EQUB 200 + 0           \ Text token 0: Background colour blue, print "PRESS
                        \ ANY KEY" at (64, 100), set text background to black

 EQUB &FF               \ End of token

