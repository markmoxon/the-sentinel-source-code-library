\ ******************************************************************************
\
\       Name: PrintLineFeed
\       Type: Subroutine
\   Category: Text
\    Summary: Print a line feed
\
\ ******************************************************************************

.PrintLineFeed

 LDA yTextCursor        \ Fetch the row number containing the text cursor into A

 CLC                    \ Increment A to move down to the next row
 ADC #1

 CMP #25                \ If the new row is in the range 0 to 24 then the cursor
 BCC prlf1              \ is still on-screen, so jump to prlf1 to skip the
                        \ following instruction

 LDA #0                 \ We just moved off the bottom of the screen, so set A
                        \ to 0 so the cursor moves to the top of the screen

.prlf1

 STA yTextCursor        \ Update the text cursor row in yTextCursor with the new
                        \ value in A

 RTS                    \ Return from the subroutine

