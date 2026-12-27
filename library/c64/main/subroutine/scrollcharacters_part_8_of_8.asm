\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 8 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Revert modifications and set variables for the next scroll
\
\ ******************************************************************************

.char41

 LDA #1                 \ Set A = 1 to use to revert the ADC #-39 instruction
                        \ that we modified in part 1 back to an ADC #1

 LDX startOffset        \ Retrieve the value of X that we used to make the code
                        \ modifications in part 1, so we can revert them

 CPX #200               \ If X >= 200 then we didn't make any modifications, so
 BCS char42             \ jump to char42 to skip the following

 STA char8+1-5,X        \ Revert the five ADC #-39 modifications that we did in
 STA char16+1-5,X       \ part 1 by setting the operands to 1 to take us back to
 STA char24+1-5,X       \ the original ADC #1 instructions
 STA char32+1-5,X
 STA char40+1-5,X

 CPX #195               \ If X >= 195 then we didn't make any modifications in
 BCS char42             \ the second batch, so jump to char42 to skip the
                        \ following

 STA char8+1,X          \ Revert the five ADC #0 modifications that we did in
 STA char16+1,X         \ part 1 by setting the operands to 1 to take us back to
 STA char24+1,X         \ the original ADC #1 instructions
 STA char32+1,X
 STA char40+1,X

.char42

 LDX yScreenOffset      \ Set A to the character number at the start of the
 LDA startCharacter,X   \ yScreenOffset character row in the character memory
                        \ for the unscrolled game screen

 CLC                    \ Add xScreenOffset to get the character number at the
 ADC xScreenOffset      \ screen offset of (xScreenOffset, yScreenOffset)

 STA panUpStartChar     \ Store the result in panUpStartChar so we can use it in
                        \ the next call to this routine in the event that we are
                        \ panning up

 RTS                    \ Return from the subroutine

