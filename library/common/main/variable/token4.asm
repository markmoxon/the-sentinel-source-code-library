\ ******************************************************************************
\
\       Name: token4
\       Type: Variable
\   Category: Text
\    Summary: Text token 4: Black background, print "PRESS ANY KEY" at (192, 64)
\             and "LANDSCAPE" two chars right of (64, 768), move cursor right
\  Deep dive: Text tokens
\
\ ******************************************************************************

.token4

 EQUB 200 + 11          \ Text token 11: Configure text to be printed at the
                        \ graphics cursor and set the background colour to
                        \ colour 1 (black)

IF _BBC_VERSION

 EQUB 200 + 9           \ Text token 9: Move the graphics cursor to (192, 64)

ELIF _C64_VERSION

 EQUB 200 + 9           \ Text token 9: Move the text cursor to (3, 24)

ENDIF

 EQUB 200 + 17          \ Text token 17: Print "PRESS ANY KEY"

IF _BBC_VERSION

 EQUB 200 + 7           \ Text token 7: Move the graphics cursor to (64, 768)

ELIF _C64_VERSION

 EQUB 200 + 7           \ Text token 7: Move the text cursor to (1, 2)

ENDIF

 EQUB 9, 9              \ VDU 9, 9
                        \
                        \ Move the cursor right by two characters

 EQUB 200 + 13          \ Text token 13: Print "LANDSCAPE"

 EQUB 9                 \ VDU 9
                        \
                        \ Move the cursor right by one character, so it moves on
                        \ to the next character

 EQUB &FF               \ End of token

