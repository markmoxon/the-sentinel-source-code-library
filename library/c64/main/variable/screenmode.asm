\ ******************************************************************************
\
\       Name: screenMode
\       Type: Variable
\   Category: Graphics
\    Summary: The current screen mode (multicolour text or multicolour bitmap)
\
\ ******************************************************************************

.screenMode

 EQUB 0                 \ The current screen mode
                        \
                        \  * Bit 7 clear = multicolour bitmap mode with the
                        \                  bitmap at &E000 to &FFFF and colour
                        \                  data at &CC00 to &CFFF
                        \
                        \  * Bit 7 set = multicolour text mode with character
                        \                memory at &4000 to &47FF and screen
                        \                memory at &7C00 to &7FFF

