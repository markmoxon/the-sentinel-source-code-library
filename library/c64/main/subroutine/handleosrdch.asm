\ ******************************************************************************
\
\       Name: HandleOSRDCH
\       Type: Subroutine
\   Category: Keyboard
\    Summary: Implement the BBC Micro operating system's OSRDCH call to read a
\             character
\
\ ------------------------------------------------------------------------------
\
\ Returns:
\
\   A                   The ASCII code of the read character
\
\   C flag              The C flag is clear to indicate that a key press has
\                       been read
\
\ ******************************************************************************

.HandleOSRDCH

 STX xStoreOS           \ Store X in xStoreOS so it can be preserved across
                        \ calls to OSRDCH

 STY yStoreOS           \ Store Y in yStoreOS so it can be preserved across
                        \ calls to OSRDCH

.rdch1

 LDX previousKeyPress   \ Set X to the key number of the key that was pressed
                        \ and returned by the previous call to OSRDCH

 JSR ScanForSpecificKey \ Scan the keyboard for the key in X, returning &FF in X
                        \ and setting the N flag if the key is being pressed

 BMI rdch1              \ The N flag will be set if the same key is still being
                        \ pressed, so loop back to rdch1 to wait until the key
                        \ is released

.rdch2

 LDA #0                 \ Set lowerCaseMask to all clear bits, so by default we
 STA lowerCaseMask      \ leave the input as an upper case character

 LDX #7 << 3 + 1        \ Set X to the key number for column 1, row 7, which is
                        \ the left SHIFT key

 JSR ScanForSpecificKey \ If the left SHIFT key is being held down, jump to
 BMI rdch3              \ rdch3 to leave lowerCaseMask at zero for reading
                        \ capital letters

 LDX #4 << 3 + 6        \ Set X to the key number for column 6, row 4, which is
                        \ the right SHIFT key

 JSR ScanForSpecificKey \ If the right SHIFT key is being held down, jump to
 BMI rdch3              \ rdch3 to leave lowerCaseMask at zero for reading
                        \ capital letters

                        \ If we get here then neither SHIFT key is being held
                        \ down

 LDA #%01000000         \ Set bit 6 of lowerCaseMask so we can apply this to the
 STA lowerCaseMask      \ key number we read to convert it into lower case

.rdch3

 LDX #7 << 3 + 7        \ We now work through the whole keyboard, testing for
                        \ key presses
                        \
                        \ We start from column 7, row 7 and work down to column
                        \ 0, row 0, working through each column and then each
                        \ row, so set a counter in X to work through the key
                        \ numbers

.rdch4

 STX keyToScan          \ Set keyToScan to the key we want to scan for, which is
                        \ in X

 CPX #7 << 3 + 1        \ If X is the key number for the left SHIFT key, jump to
 BEQ rdch5              \ rdch5 to move on to the next key as pressing SHIFT
                        \ does not return a result from OSRDCH

 CPX #4 << 3 + 6        \ If X is the key number for the right SHIFT key, jump
 BEQ rdch5              \ to rdch5 to move on to the next key as pressing SHIFT
                        \ does not return a result from OSRDCH

 JSR ScanForSpecificKey \ If the key in X is being pressed, jump to rdch6 to
 BMI rdch6              \ process this key press and return from the subroutine

.rdch5

 LDX keyToScan          \ Set X to the next key to scan for, by decrementing the
 DEX                    \ key number

 BPL rdch4              \ Loop back until we have checked the entire keyboard

 BMI rdch2              \ If we get here then no key is being pressed, so loop
                        \ back to rdch2 to do another scan (this BMI is
                        \ effectively a JMP as we just passed through a BPL)

.rdch6

 LDA keyToScan          \ If we get here then a key has been pressed, so set A
                        \ to the key number

 STA previousKeyPress   \ Store the key number in previousKeyPress to we can
                        \ check to make sure it has been released in the next
                        \ call to OSRDCH

 ORA lowerCaseMask      \ Apply bit 4 from lowerCaseMask, so this will set bit 6
                        \ of the key number if SHIFT is not being held down, to
                        \ produce a lower case letter from the following lookup

 TAX                    \ Set A to the entry from the keyNumberToASCII table for
 LDA keyNumberToASCII,X \ this key number, which will return the ASCII character
                        \ of the key being pressed

 LDX xStoreOS           \ Restore the value of X from xStoreOS that we
                        \ stored at the start of the routine, so that it's
                        \ preserved

 LDY yStoreOS           \ Restore the value of Y from yStoreOS that we
                        \ stored at the start of the routine, so that it's
                        \ preserved

 CLC                    \ Clear the C flag to indicate that a valid character
                        \ has been read

 RTS                    \ Return from the subroutine

