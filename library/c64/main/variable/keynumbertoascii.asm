\ ******************************************************************************
\
\       Name: keyNumberToASCII
\       Type: Variable
\   Category: Keyboard
\    Summary: A table for converting keyboard matrix numbers into upper case or
\             lower case ASCII characters
\
\ ******************************************************************************

.keyNumberToASCII

 EQUB &7F, "3579+\1"        \ Row 0 (&7F is INSERT/DELETE)
 EQUB &0D, "WRYIP*", 0      \ Row 1 (&0D is RETURN, 0 is left arrow)
 EQUB 0, "ADGJL;", 0        \ Row 2 (0 is cursor left/right, 0 is CTRL)
 EQUB 0, "4680-", &1E, "2"  \ Row 3 (0 is F7, &1E is CLR/HOME)
 EQUB 0, "ZCBM.", &10, " "  \ Row 4 (0 is F1, &10 is right SHIFT)
 EQUB 0, "SFHK:=", 0        \ Row 5 (0 is F3, 0 is C=)
 EQUB 0, "ETUO@^Q"          \ Row 6 (0 is F5)
 EQUB 0, &10, "XVN,/", 0    \ Row 7 (0 is cursor up/down, &10 is right SHIFT,
                            \        0 is RUN/STOP)

 EQUB &7F, "3579+\1"        \ Row 0 (&7F is INSERT/DELETE)
 EQUB &0D, "wryip*", 0      \ Row 1 (&0D is RETURN, 0 is left arrow)
 EQUB 0, "adgjl;", 0        \ Row 2 (0 is cursor left/right, 0 is CTRL)
 EQUB 0, "4680-", &1E, "2"  \ Row 3 (0 is F7, &1E is CLR/HOME)
 EQUB 0, "zcbm.", 0, " "    \ Row 4 (0 is F1, 0 is right SHIFT)
 EQUB 0, "sfhk:=", 0        \ Row 5 (0 is F3, 0 is C=)
 EQUB 0, "etuo@^q"          \ Row 6 (0 is F5)
 EQUB 0, 0, "xvn,?", 0      \ Row 7 (0 is cursor up/down, 0 is right SHIFT,
                            \        0 is RUN/STOP)

