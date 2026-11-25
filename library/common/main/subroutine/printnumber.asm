\ ******************************************************************************
\
\       Name: PrintNumber
\       Type: Subroutine
\   Category: Text
\    Summary: Print a number as a single digit, printing zero as a capital "O"
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The number to be printed (0 to 9)
\
\ ******************************************************************************

.PrintNumber

 CLC                    \ Convert the number in A into an ASCII digit by adding
 ADC #'0'               \ ASCII "0"

                        \ Fall into PrintDigit to print the digit in A

