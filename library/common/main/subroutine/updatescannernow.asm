\ ******************************************************************************
\
\       Name: UpdateScannerNow
\       Type: Subroutine
\   Category: Scanner/energy row
\    Summary: Update the scanner to a new state
\  Deep dive: The scanner
\             Random number generation
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The new state of the scanner:
\
\                         * 0 = fill scanner with black (scanner is off)
\
\                         * 4 = fill the scanner with static in colour 3 (for
\                               when the player is being scanned)
\
\                         * 8 = fill scanner with colour 3 (pause)
\
\ ------------------------------------------------------------------------------
\
\ Other entry points:
\
\   scan6               Contains an RTS
\
\ ******************************************************************************

.UpdateScannerNow

 STA lastScannerState   \ Store the new state of the scanner in lastScannerState
                        \ so we can use this to check for when the scanner state
                        \ changes in the future

 STA scannerState       \ Store the new state of the scanner in scannerState so
                        \ we can refer to it (and possibly change it) during the
                        \ routine

IF _BBC_VERSION

                        \ We start by calculating the screen address of the
                        \ scanner, which is 79 bytes before the start of the
                        \ player's scrolling landscape view (79 bytes represents
                        \ ten character blocks of eight bytes each, less one
                        \ byte, so the scanner address is the second pixel row
                        \ in the character block that's ten blocks from the
                        \ right end of the energy icon and scanner row at the
                        \ top of the screen (the top pixel row contains the
                        \ scanner box border)
                        \
                        \ viewScreenAddr(1 0) contains the address of the
                        \ latter, so we can simply subtract 79

 LDA viewScreenAddr     \ Set (A screenAddr) = viewScreenAddr(1 0) - &004F
 SEC                    \                    = viewScreenAddr(1 0) - 79
 SBC #&4F
 STA screenAddr
 LDA viewScreenAddr+1
 SBC #&00

 CMP #&60               \ If the high byte in A < &60 then the new address is
 BCS scan1              \ before the start of screen memory, so add &20 to the
 ADC #&20               \ high byte so the address wraps around within the range
                        \ of screen memory between &6000 and &8000

.scan1

 STA screenAddr+1       \ Store the high byte of the result, so we now have:
                        \
                        \   screenAddr(1 0) = viewScreenAddr(1 0) - 79
                        \
                        \ with the address wrapped around as required

ELIF _C64_VERSION

 LDA lastScannerState   \ If the new state of the scanner is 0 then jump to
 BEQ scan1              \ scan1 to set scannerBlock to zero, so we disable the
                        \ three scanner sprites and blank the scanner

 LDA #%00001110         \ If we get here then the new state of the scanner is
                        \ not 0, so set bits 1 to 3 of A so we enable the three
                        \ below

.scan1

 STA scannerBlock       \ Store the sprite configuration in scannerBlock so we
                        \ can use it in the following block (we overwrite it
                        \ afterwards)

 LDA VIC+&15            \ Set bits 1 to 3 of VIC register &15 to the value in A,
 AND #%11110001         \ so we disable sprites 1 to 3 if the new state of the
 ORA scannerBlock       \ scanner is 0 (so the scanner is blank), or enable them
 STA VIC+&15            \ otherwise (so the scanner is populated by the three
                        \ sprites)

ENDIF

 LDA #8                 \ The inside portion of the scanner consists of eight
 STA scannerBlock       \ character blocks (the box edges on either side are
                        \ outside of these eight blocks), so set scannerBlock
                        \ to 8 so we can use it to count through the character
                        \ blocks as we draw the scanner

.scan2

IF _BBC_VERSION

                        \ Each character block contains one pixel row at the top
                        \ for the top scanner box edge, then four pixel rows of
                        \ scanner content, followed by another pixel row for the
                        \ bottom scanner box edge
                        \
                        \ We now draw the four pixel rows of scanner content,
                        \ avoiding drawing over the top and bottom edges

 LDY #3                 \ Set Y = 3 to use as a counter for drawing four pixel
                        \ rows in the drawing loop

 JSR GetRandomNumber    \ Set A to a random number to seed the drawing loop, of
                        \ which we use two bits for each of the four pixel bytes
                        \ we draw

 JMP scan4              \ Jump to scan4 to join the drawing loop

.scan3

 LDA scannerStatic      \ Shift the random number in scannerStatic to the right
 LSR A                  \ by two places
 LSR A

.scan4

 STA scannerStatic      \ Store the random number in scannerStatic (on the first
                        \ iteration this is the full random number, while on
                        \ subsequent iterations the number is shifted right by
                        \ two places on each loop)

ELIF _C64_VERSION

                        \ The scanner is displayed with sprites 1 to 3 from left
                        \ to right, in the following fixed positions (which were
                        \ configured in the Entry routine):
                        \
                        \   * Sprite 1 at pixel coordinate (264, 51)
                        \
                        \   * Sprite 2 at pixel coordinate (288, 51)
                        \
                        \   * Sprite 3 at pixel coordinate (312, 51)
                        \
                        \ Each sprite is three bytes wide, so the addresses of
                        \ the top row of the scanner contents are as follows:
                        \
                        \   * Sprite 1's top row is at SPRITES + &40, &41, &42
                        \
                        \   * Sprite 2's top row is at SPRITES + &80, &81, &82
                        \
                        \   * Sprite 3's top row is at SPRITES + &C0, &C1
                        \
                        \ The scanner is eight pixel bytes wide, so we only need
                        \ two bytes at the top of sprite 3
                        \
                        \ The scannerSprite table contains these offsets in
                        \ reverse order (as we are decrementing the counter in
                        \ scannerBlock to work along the scanner), and the
                        \ counter is going from 8 to 1 rather than 7 to 0
                        \
                        \ So we can work out the address of the top pixel byte
                        \ in the relevant sprite for the scanner block we are
                        \ updating, by fetching the offset from entry X - 1 in
                        \ the scannerSprite table and adding the offset to
                        \ SPRITES

 LDX scannerBlock       \ Set screenAddr(1 0) = SPRITES + entry X-1 from the
 LDA scannerSprite-1,X  \                       scannerSprite table
 STA screenAddr         \
 LDA #HI(SPRITES)       \ So screenAddr(1 0) is the address of the top pixel
 STA screenAddr+1       \ byte in the sprite we want to update

 LDY #9                 \ We now populate the top four pixel bytes in the sprite
                        \ to fill this part of the scanner
                        \
                        \ Each sprite is three pixels wide, so we set an offset
                        \ into the sprite definition in Y for the byte we want
                        \ to update, and decrement by three on each loop to work
                        \ our way through the four pixel rows (as decrementing
                        \ by three will move up one row in the definition)
                        \
                        \ Y therefore iterates through 9, 6, 3 and 0 from the
                        \ start of the sprite definition, which we can use as an
                        \ offset from screenAddr(1 0) for the pixel byte we need
                        \ to update

.scan3

 DEC scan4+1            \ Decrement the address in the LDA instruction at scan4
                        \ so we work our way backwards through the set of random
                        \ numbers atrandomStatic

.scan4

 LDA randomStatic       \ Set A to the next random number from the page of 256
                        \ random numbers at randomStatic, which we randomised
                        \ in the Entry routine

ENDIF

 AND #%00000011         \ Extract bits 0 and 1 from the random number, so we
                        \ get two different random bits on each iteration and
                        \ a value of A in the range 0 to 3

 ORA scannerState       \ Add the scanner state to the two random bits to get
                        \ the following:
                        \
                        \   * If scannerState = 0 then this leaves A in the
                        \     range 0 to 3
                        \
                        \   * If scannerState = 4 then this sets A into the
                        \     range 4 to 7
                        \
                        \   * If scannerState = 8 then this sets A into the
                        \     range 8 to 11

 TAX                    \ Copy A into X so we can use it as an index into the
                        \ scannerPixelByte table

 LDA scannerPixelByte,X \ Set A to the X-th pixel byte from the relevant part of
                        \ the scannerPixelByte lookup table, which will return a
                        \ pixel byte containing black, random static or colour
                        \ 3, according to the value of scannerState

 STA (screenAddr),Y     \ Draw the Y-th pixel row for this character block in
                        \ the scanner

IF _BBC_VERSION

 DEY                    \ Decrement the pixel row counter in Y

ELIF _C64_VERSION

 DEY                    \ Decrement the sprite byte counter in Y by three to
 DEY                    \ move up a row in the sprite definition
 DEY

ENDIF

 BPL scan3              \ Loop back to scan3 to draw the next pixel row until we
                        \ have drawn all four pixel rows

                        \ We now move along the scanner to draw the next
                        \ character block to the right

IF _BBC_VERSION

 LDA screenAddr         \ Set (A screenAddr) = screenAddr(1 0) + 8
 CLC
 ADC #&08
 STA screenAddr
 LDA screenAddr+1
 ADC #&00

 CMP #&80               \ If the high byte in A >= &80 then the new address is
 BCC scan5              \ past the end of screen memory, so subtract &20 from
 SBC #&20               \ the high byte so the address wraps around within the
                        \ range of screen memory between &6000 and &8000

.scan5

 STA screenAddr+1       \ Store the high byte of the result, so we now have:
                        \
                        \   screenAddr(1 0) = screenAddr(1 0) + 8
                        \
                        \ with the address wrapped around as required
                        \
                        \ This updates screenAddr(1 0) to point to the next
                        \ character block to the right, so we move along the
                        \ scanner

ENDIF

 DEC scannerBlock       \ Decrement scannerBlock to move on to the next block
                        \ in the scanner

 BEQ scan6              \ If we have drawn all eight columns, jump to scan6 to
                        \ return

 LDA scannerBlock       \ If scannerBlock <> 4 then loop back to scan2 to keep
 CMP #4                 \ drawing the scanner
 BNE scan2

                        \ If we get here then scannerBlock = 4, so we have drawn
                        \ the left half of the scanner

 LDA playerTileIsHidden \ If playerTileIsHidden <> 64 then the player's tile is
 CMP #64                \ not hidden from the Sentinel or sentry doing the scan,
 BNE scan2              \ so loop back to scan2 to keep drawing the scanner

 LDA #0                 \ If we get here then playerTileIsHidden = 64, so the
 STA scannerState       \ player's tile is hidden from the Sentinel or sentry
                        \ doing the scan
                        \
                        \ We represent this by only filling the left half of the
                        \ scanner and leaving the right half blank, so set
                        \ scannerState to zero so the rest of the fill routine
                        \ fills the right half with black

 BEQ scan2              \ Jump back to scan2 to keep drawing the scanner (this
                        \ BEQ is effectively a JMP as A is always zero)

.scan6

 RTS                    \ Return from the subroutine

