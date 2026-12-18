\ ******************************************************************************
\
\       Name: DrawIcon
\       Type: Subroutine
\   Category: Scanner/energy row
\    Summary: Draw a single icon in the top-left corner of the screen (via the
\             icon screen buffer at iconBuffer) and move along to the right
\  Deep dive: Screen buffers
\             The energy icons
\             The scanner
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The type of icon to draw:
\
\                         * 0 = Blank
\
\                         * 1 = Robot
\
\                         * 2 = Tree (left)
\
\                         * 3 = Tree (right)
\
\                         * 4 = Boulder (left)
\
\                         * 5 = Boulder (right)
\
\                         * 6 = High-energy robot
\
\                         * 7 = Scanner box (left)
\
\                         * 8 = Scanner box (middle)
\
\                         * 9 = Scanner box (right)
\
\   xIconCounter        The column in which to draw the icon
\
\ ------------------------------------------------------------------------------
\
\ Returns:
\
\   A                   A is preserved
\
\ ******************************************************************************

.DrawIcon

 PHA                    \ Store the icon type on the stack so we can preserve it

IF _BBC_VERSION

 ASL A                  \ Set X = (A * 8) + 7
 ASL A                  \
 ASL A                  \ Each icon definition in iconData contains eight bytes,
 ORA #7                 \ so we can use this as an index into iconData, where it
 TAX                    \ points to the last of the eight bytes for icon A (as
                        \ we added 7 to A * 8 with the ORA instruction)

                        \ We now calculate the address of the icon in the screen
                        \ buffer at iconBuffer
                        \
                        \ The icon needs to be drawn in column xIconCounter,
                        \ where each column is eight pixels wide, and because
                        \ the screen is split into 8x8-pixel character blocks of
                        \ eight bytes in each, the icon is in screen memory at
                        \ this address, which we store in (Q P):
                        \
                        \   (Q P) = iconBuffer + xIconCounter * 8
                        \
                        \ This is calculated by doing half the sum first, and
                        \ then doubling the result, like this:
                        \
                        \   (iconBuffer / 2) + (xIconCounter * 4)
                        \
                        \ The calculation is done this way to cater for values
                        \ of xIconCounter between 32 and 39, as multiplying 32
                        \ by 8 won't fit into one byte, but multiplying by 4
                        \ will fit (and doubling just requires a simple shift)

 LDA xIconCounter       \ Set P = xIconCounter * 4 + LO(iconBuffer / 2)
 ASL A                  \
 ASL A                  \ so those are the low bytes
 ADC #LO(iconBuffer)/2
 STA P

 LDA #HI(iconBuffer)/2  \ Set A = 0 + HI(iconBuffer / 2)
 ADC #0                 \
                        \ and those are the high bytes, with the result of the
                        \ half sum in (A P)

 ASL P                  \ Set (Q P) = (A P) * 2
 ROL A                  \           = iconBuffer + xIconCounter * 8
 STA Q                  \
                        \ So we now have the address within the icon screen
                        \ buffer for the icon we want to draw

 LDY #7                 \ We now copy eight bytes of icon data into the icon
                        \ screen buffer at iconBuffer

.deni1

 LDA iconData,X         \ Copy the X-th byte of icon data to the Y-th byte of
 STA (P),Y              \ (Q P)

 DEX                    \ Decrement the source byte counter

 DEY                    \ Decrement the destination byte counter

 BPL deni1              \ Loop back until we have copied all eight bytes


ELIF _C64_VERSION

                        \ The energy icons are defined in character definitions
                        \ 240 onwards, so we set the character number for the
                        \ X-th character in the top screen row to character
                        \ number 220 + xIconCounter

 LDX xIconCounter       \ Set X to the column in which we want to draw the icon

 CLC                    \ The character definitions for the energy icons are
 ADC #240               \ stored in character definitions 240 onwards, so set
                        \ A = A + 240 to point to the character number for the
                        \ icon we want to draw

 STA screenStrip4,X     \ Draw the icon by storing the character number in A in
                        \ the X-th character block in screen strip 4, which is
                        \ the strip along the top of the screen
                        \
                        \ So this sets the character in column X in the top row
                        \ of the screen

ENDIF

 INC xIconCounter       \ Increment the icon counter to move along to the right
                        \ by one column, as we just drew an icon

 PLA                    \ Restore the icon type into A that we stored on the
                        \ stack above

 RTS                    \ Return from the subroutine

