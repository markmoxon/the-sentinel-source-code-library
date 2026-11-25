\ ******************************************************************************
\
\       Name: UpdateScanner
\       Type: Subroutine
\   Category: Scanner/energy row
\    Summary: Update the scanner, if required
\  Deep dive: The scanner
\
\ ******************************************************************************

.UpdateScanner

 LDA scannerUpdate      \ If scannerUpdate is non-zero then the scanner is
 BNE UpdateScannerNow   \ configured to update, so jump to UpdateScannerNow to
                        \ do just that, returning from the subroutine using a
                        \ tail call

 CMP lastScannerState   \ If the scanner state has not changed since the last
 BEQ scan6              \ time we updated the scanner, jump to scan6 to return
                        \ from the subroutine without updating the scanner

                        \ Otherwise fall through into UpdateScannerNow to update
                        \ the scanner

