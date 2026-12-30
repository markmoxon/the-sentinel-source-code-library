\ ******************************************************************************
\
\       Name: SetColourPalette
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set the logical colours for each of the four physical colours in
\             the screen mode
\  Deep dive: Colours and palettes
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   Defines how the four physical colours in the palette are
\                       set:
\
\                         * If bit 7 is clear then bits 0-6 contain the physical
\                           colour to set for all four logical colours (so the
\                           screen is effectively blanked to this colour)
\
\                         * If bit 7 is set then bits 0-6 contain the offset
\                           within the colourPalettes table of the last of the
\                           four physical colours to set for logical colours
\                           3, 2, 1 and 0 (so we work backwards through the
\                           table from the offset in bits 0-6)
\
\ ******************************************************************************

.SetColourPalette

 STA T                  \ Store the argument in T

 AND #%01111111         \ Extract bits 0-6 of the argument into Y
 TAY

 LDA #3                 \ We now work through the logical colours from 3 down
 STA U                  \ to 0, setting the physical colour for each one in
                        \ turn, so set a logical colour counter in U

.pall1

 LDX T                  \ Set X to the argument in T

 BPL pall2              \ If bit 7 of the argument in T is clear, skip the
                        \ following instruction, so X contains the physical
                        \ colour in the routine's argument (i.e. the colour to
                        \ which we set all four logical colours)

                        \ If we get here then bit 7 of the argument in T is set,
                        \ which means bits 0-6 contain the offset within the
                        \ colourPalettes table of the four physical colours in
                        \ the palette
                        \
                        \ We set Y above to the value of bits 0-6, so we can use
                        \ this as the index into the colourPalettes table (we
                        \ will decrement Y below for each of the four colours,
                        \ so we end up setting all four logical colours to the
                        \ four values in the table)

 LDX colourPalettes,Y   \ Fetch the physical colour from the Y-th entry in
                        \ colourPalettes, which we now want to allocate to
                        \ logical colour U

.pall2

IF _BBC_VERSION

 LDA #19                \ Start a VDU 19 command, which sets a logical colour to
 JSR OSWRCH             \ a physical colour using the following format:
                        \
                        \   VDU 19, logical, physical, 0, 0, 0
                        \
                        \ which we output as follows:
                        \
                        \   VDU 19, U, X, 0, 0, 0

 LDA U                  \ Write the value in U, which is the logical colour we
 JSR OSWRCH             \ want to define

 TXA                    \ Set A to the value in X

 LDX #4                 \ Set X = 4 to use as a byte counter as we output the
                        \ physical colour and three zeroes

.pall3

 JSR OSWRCH             \ Write the value in A, which is the physical colour we
                        \ want to set (in the first iteration of the loop), or
                        \ one of three trailing zeroes (in later iterations)

 LDA #0                 \ Set A = 0 so the remaining three iterations of the
                        \ loop output the trailing zeroes

 DEX                    \ Decrement the byte counter

 BNE pall3              \ Loop back until we have output the whole VDU command

ELIF _C64_VERSION

 LDA U                  \ Set A to the logical colour we are defining, which is
                        \ in the range 0 to 3

 BNE pall3              \ If the colour number is non-zero, jump to pall3 to
                        \ process colours 1 to 3

                        \ If we get here then we are setting logical colour 0 in
                        \ the palette, which is the background colour

 STX VIC+&21            \ Set VIC register &21 to set the background colour to
                        \ the physical colour in X
                        \
                        \ This sets the background colour for both multicolour
                        \ text mode and multicolour bitmap mode

 JMP pall8              \ Jump to pall8 to move on to the next colour

.pall3

 CMP #2                 \ If this is not colour 2 then jump to pall4 to process
 BNE pall4              \ colours 1 and 3

                        \ If we get here then we are setting logical colour 2 in
                        \ the palette

 STX colour2            \ Store the physical colour number X in colour2 so we
                        \ can retrieve it when setting colour 1

 STX VIC+&23            \ Set VIC register &23 to set extra background colour #2
                        \ to the physical colour in X
                        \
                        \ This sets colour 2 for multicolour text mode but not
                        \ multicolour bitmap mode - the latter is set in screen
                        \ RAM alongside colour 1 in pall6

 JMP pall8              \ Jump to pall8 to move on to the next colour

.pall4

 BCC pall6              \ If A < 2 then this must be colour 1, so jump to pall6
                        \ to process colour 1

                        \ If we get here then we are setting logical colour 3 in
                        \ the palette, which set in colour RAM

 TXA                    \ Set A to the physical colour number in X, to use as
                        \ the value that we will store in colour RAM

 BIT screenMode         \ If bit 7 of screenMode is clear then the screen is in
 BPL pall5              \ multicolour bitmap mode and this is not the main game
                        \ screen, so skip the following instruction

 ORA #%00001000         \ The current screen mode is the multicolour text mode,
                        \ so set bit 3 of A to indicate that the characters in
                        \ this screen mode are multicolour (so they have four
                        \ colours as defined in the VIC registers and colour
                        \ RAM, as opposed to being single colour characters)

.pall5

 JSR SetColourRAM       \ Set the 1000 bytes in colour RAM to the value in A, to
                        \ set logical colour 3 to the correct colour from the
                        \ palette for every character block on-screen
                        \
                        \ This sets colour 3 for both multicolour text mode and
                        \ multicolour bitmap mode

 JMP pall8              \ Jump to pall8 to move on to the next colour

.pall6

                        \ If we get here then we are setting logical colour 1 in
                        \ the palette

 TXA                    \ Set A to the physical colour number in X

 STA VIC+&22            \ Set VIC register &22 to set extra background colour #1
                        \ to the physical colour in A
                        \
                        \ This sets colour 1 for multicolour text mode but not
                        \ multicolour bitmap mode - we do the latter next, at
                        \ the same time as setting colour 2

                        \ For multicolour bitmap mode, the screen's colour data
                        \ is stored in screen RAM from &CC00 to &CFFF (as
                        \ configured in the SetScreenMode routine)
                        \
                        \ Each byte in this block of colour data contains two
                        \ colours, with colour 1 in the top nibble (bits 4 to 7)
                        \ and colour 2 in the bottom nibble (bits 0 to 3), so
                        \ that's what we set up now

 ASL A                  \ Shift the physical colour for logical colour 1 into
 ASL A                  \ the top nibble of A
 ASL A
 ASL A

 ORA colour2            \ Put the physical colour for logical colour 2, which we
                        \ stored in colour2 above, into the bottom nibble of A

 LDX #0                 \ Set a byte counter in X to work through each page of
                        \ memory in &CC00 to &CFFF, from 0 to 255

.pall7

 STA &CC00,X            \ Set the X-th byte of &CC00 to the colour data in A

 STA &CD00,X            \ Set the X-th byte of &CD00 to the colour data in A

 STA &CE00,X            \ Set the X-th byte of &CE00 to the colour data in A

 STA &CF00,X            \ Set the X-th byte of &CF00 to the colour data in A

 DEX                    \ Decrement the byte counter

 BNE pall7              \ Loop back until we have set all 256 bytes in all four
                        \ pages to the colour data for colours 1 and 2

.pall8

ENDIF

 DEY                    \ Decrement the colourPalettes index in Y

 DEC U                  \ Decrement the logical colour counter in U

 BPL pall1              \ Loop back until we have defined the logical colours
                        \ for all four physical colours

 RTS                    \ Return from the subroutine

