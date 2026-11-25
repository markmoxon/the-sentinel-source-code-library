\ ******************************************************************************
\
\       Name: ReadKeyboard
\       Type: Subroutine
\   Category: Keyboard
\    Summary: Enable the keyboard and read a character from it
\
\ ------------------------------------------------------------------------------
\
\ Returns:
\
\   A                   The character read from the keyboard
\
\ ******************************************************************************

.ReadKeyboard

 JSR EnableKeyboard     \ Select the keyboard as the input stream and flush the
                        \ keyboard buffer

                        \ Fall through into ReadCharacter to read a character
                        \ from the keyboard and return it in A

