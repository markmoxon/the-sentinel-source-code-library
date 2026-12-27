\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 1 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the landscape view by updating the character numbers in
\             screen memory
\
\ ******************************************************************************

.ScrollCharacters

 LDA xScreenOffset      \ Set A = xScreenOffset * 5
 ASL A                  \
 ASL A                  \ The addition works because xScreenOffset < 40, so we
 ADC xScreenOffset      \ know bit 6 is clear and the second ASL A will
                        \ therefore clear the C flag for the addition to work

 EOR #&FF               \ Set X = 200 + (~A + C)
 SEC                    \       = 200 + (~A + 1)
 ADC #200               \       = 200 - A
 TAX                    \       = 200 - (xScreenOffset * 5)
                        \       = (40 - xScreenOffset) * 5
                        \
                        \ xScreenOffset is in the range 0 to 39, so this sets
                        \ X to a multiple of 5 in the range 5 to 200, where:
                        \
                        \   * X = 5 when xScreenOffset is 39
                        \
                        \   * X = 10 when xScreenOffset is 38
                        \
                        \   * X = 15 when xScreenOffset is 37
                        \
                        \   ...
                        \
                        \   * X = 190 when xScreenOffset is 2
                        \
                        \   * X = 195 when xScreenOffset is 1
                        \
                        \   * X = 200 when xScreenOffset is 0
                        \
                        \ In other words, X is the offset within each character
                        \ row in screen memory where the character numbering
                        \ character numbering restarts and wraps around,
                        \ multiplied by 5
                        \
                        \ We use this to modify the code below to implement a
                        \ two-stage fill for each character row

 STX startOffset        \ Store the result in startOffset so we can retrieve it
                        \ at the end of the routine so we can revert the code
                        \ modifications we are about to make

 CPX #200               \ If X >= 200 then jump to char1 to skip the following
 BCS char1              \ code modifications, as we know xScreenOffset is 0 and
                        \ we therefore don't need to modify the code to change
                        \ the character number in column xScreenOffset

                        \ If we get here then C is in the range 5 to 195

 LDA #LO(-39)           \ Modify the operand of one of the ADC #1 instructions
 STA char8+1-5,X        \ in the batch at char8 to ADC #-39, at the following
                        \ position:
                        \
                        \   * Modify the first ADC when xScreenOffset is 39
                        \
                        \   * Modify the second ADC when xScreenOffset is 38
                        \
                        \   * Modify the third ADC when xScreenOffset is 37
                        \
                        \   ...
                        \
                        \   * Modify the penultimate ADC when xScreenOffset is 2
                        \
                        \   * Modify the last ADC when xScreenOffset is 1
                        \
                        \ This works because X is a multiple of five, and each
                        \ of the ADC/STA pairs in the batch at char8 takes up
                        \ five bytes
                        \
                        \ To be more explicit, char8 is at address &B076, so
                        \ when X = 5, the address calculation is this:
                        \
                        \   char8+1 - 5 + X = &B076 + 1 - 5 + 5
                        \                   = &B077
                        \                   = operand of first ADC at char8
                        \
                        \   char8+1 - 5 + 195 = &B076 + 1 - 5 + 196
                        \                     = &B135
                        \                     = operand of last ADC at char8
                        \
                        \ The ADC #-39 instruction is inserted at the point
                        \ where we want the sequence of numbers in the character
                        \ row to jump back to the start of the 40-number
                        \ sequence, so if we want to insert a sequence like
                        \ this:
                        \
                        \   5 6 7 8 9 10 ... 35 36 37 38 39 0 1 2 3 4
                        \
                        \ then the ADC #-39 instruction will inserted between
                        \ the 39 and the 0, because xScreenOffset = 5

 STA char16+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char16

 STA char24+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char24

 STA char32+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char32

 STA char40+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char40

 CPX #195               \ If X >= 195 then jump to char1 to skip the following
 BCS char1              \ code modifications

                        \ If we get here then C is in the range 5 to 190, so we
                        \ didn't just modify the last ADC in the batch

 LDA #0                 \ Modify the operand of the next ADC #1 instruction
 STA char8+1,X          \ after the instruction that we modified above, changing
                        \ the instruction to ADC #0
                        \
                        \ This ensures that the sequence of numbers continues
                        \ correctly, because the ADC#-39 will set the C flag and
                        \ we therefore need the next ADC instruction to add 0
                        \ rather than 1 (as the latter would actually add 2 with
                        \ the set C flag)

 STA char16+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char16

 STA char24+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char24

 STA char32+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char32

 STA char40+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char40

.char1

 LDY lastPanKeyPressed  \ Set Y to the direction of the last pan key that was
                        \ pressed (which may not still be held down)
                        \
                        \ So this contains the direction of any scrolling that
                        \ we still need to apply, as follows:
                        \
                        \   * 0 = pan right
                        \
                        \   * 1 = pan left
                        \
                        \   * 2 = pan up
                        \
                        \   * 3 = pan down

 LDA branchOffset,Y     \ Set A to the value from the branchOffset table for the
                        \ scroll direction in Y, which we use to modify the
                        \ destinations of the BCC instructions at char2, char10,
                        \ char18, char26 and char34, so that they jump to the
                        \ correct code for fetching the starting numbers for the
                        \ newly scrolled character numbers in each character row
                        \
                        \ The same offset can be used to modify all five BCC
                        \ instructions as the structure of the code is identical
                        \ for each screen strip, and therefore so are the branch
                        \ offsets (as they are relative to the BCC instruction)

 STA char2+1            \ Modify the BCC instruction at char2

 STA char10+1           \ Modify the BCC instruction at char10

 STA char18+1           \ Modify the BCC instruction at char18

 STA char26+1           \ Modify the BCC instruction at char26

 STA char34+1           \ Modify the BCC instruction at char34

                        \ Now that we have prepared the code, we start the
                        \ process of filling each screen strip with character
                        \ numbers to scroll the screen in the right direction
                        \ for the pan

