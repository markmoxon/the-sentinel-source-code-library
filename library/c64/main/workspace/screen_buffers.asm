\ ******************************************************************************
\
\       Name: Screen buffers
\       Type: Workspace
\    Address: &E000 to &FF3F
\   Category: Workspaces
\    Summary: The screen buffers, one for each character row
\
\ ******************************************************************************

 ORG &E000              \ Set the assembly address to &E000

.iconBuffer

 SKIP 320               \ The screen buffer for the energy icon and scanner row
                        \ at the top of the screen

.screenBufferRow0

 SKIP 320               \ The screen buffer for the first row of the landscape
                        \ view

.screenBufferRow1

 SKIP 320               \ The screen buffer for the second row of the landscape
                        \ view

.screenBufferRow2

 SKIP 320               \ The screen buffer for the third row of the landscape
                        \ view

.screenBufferRow3

 SKIP 320               \ The screen buffer for the fourth row of the landscape
                        \ view

.screenBufferRow4

 SKIP 320               \ The screen buffer for the fifth row of the landscape
                        \ view

.screenBufferRow5

 SKIP 320               \ The screen buffer for the sixth row of the landscape
                        \ view

.screenBufferRow6

 SKIP 320               \ The screen buffer for the seventh row of the landscape
                        \ view

.screenBufferRow7

 SKIP 320               \ The screen buffer for the eighth row of the landscape
                        \ view

.screenBufferRow8

 SKIP 320               \ The screen buffer for the ninth row of the landscape
                        \ view

.screenBufferRow9

 SKIP 320               \ The screen buffer for the tenth row of the landscape
                        \ view

.screenBufferRow10

 SKIP 320               \ The screen buffer for the 11th row of the landscape
                        \ view

.screenBufferRow11

 SKIP 320               \ The screen buffer for the 12th row of the landscape
                        \ view

.screenBufferRow12

 SKIP 320               \ The screen buffer for the 13th row of the landscape
                        \ view

.screenBufferRow13

 SKIP 320               \ The screen buffer for the 14th row of the landscape
                        \ view

.screenBufferRow14

 SKIP 320               \ The screen buffer for the 15th row of the landscape
                        \ view

.screenBufferRow15

 SKIP 320               \ The screen buffer for the 16th row of the landscape
                        \ view

.screenBufferRow16

 SKIP 320               \ The screen buffer for the 17th row of the landscape
                        \ view

.screenBufferRow17

 SKIP 320               \ The screen buffer for the 18th row of the landscape
                        \ view

.screenBufferRow18

 SKIP 320               \ The screen buffer for the 19th row of the landscape
                        \ view

.screenBufferRow19

 SKIP 320               \ The screen buffer for the 20th row of the landscape
                        \ view

.screenBufferRow20

 SKIP 320               \ The screen buffer for the 21st row of the landscape
                        \ view

.screenBufferRow21

 SKIP 320               \ The screen buffer for the 22nd row of the landscape
                        \ view

.screenBufferRow22

 SKIP 320               \ The screen buffer for the 23rd row of the landscape
                        \ view

.screenBufferRow23

 SKIP 320               \ The screen buffer for the 24th row of the landscape
                        \ view

