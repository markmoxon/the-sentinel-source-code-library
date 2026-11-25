\ ******************************************************************************
\
\       Name: scannerState
\       Type: Variable
\   Category: Scanner/energy row
\    Summary: The current state of the scanner (black, static or pause)
\
\ ******************************************************************************

.scannerState

 EQUB 0                 \ The current state of the scanner:
                        \
                        \   * 0 = fill the scanner with black (scanner is off)
                        \
                        \   * 4 = fill the scanner with static in colour 3 (for
                        \         when the player is being scanned)
                        \
                        \   * 8 = fill the scanner with colour 3 (pause)

