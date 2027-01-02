\ ******************************************************************************
\
\       Name: HandleOSWORD10
\       Type: Subroutine
\   Category: Text
\    Summary: Implement OSWORD 10, which reads a character definition
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   (Y X)               The address of the OSWORD parameter block, which
\                       contains the number of the character to read in the
\                       first byte (the definition is written into the block
\                       from offset 1 to 8)
\
\ ******************************************************************************

.HandleOSWORD10

 STY osword10Block+1    \ Set osword10Block(1 0) to the address of the parameter
 STX osword10Block      \ block in (Y X)

 LDY #0                 \ Set characterFont to the first byte in the parameter
 LDA (osword10Block),Y  \ block, which contains the number of the character
 STA characterFont      \ definition we are to read from the font

                        \ We now calculate the offset into the bbcMicroFont font
                        \ where the character definition lies
                        \
                        \ Each character in the font takes up eight bytes, so
                        \ we start by multiplying characterFont by 8 to get an
                        \ offset we can use:
                        \
                        \   characterFont * 8
                        \
                        \ The font at bbcMicroFont starts with the space
                        \ character, which is ASCII 32, so this means we need to
                        \ subtract 32 * 8 = 256 bytes to get the offset into the
                        \ bbcMicroFont table:
                        \
                        \   characterFont * 8 - 256
                        \
                        \ Finally we add the address of bbcMicroFont to the
                        \ result to get the address of the character definition,
                        \ like this:
                        \
                        \   bbcMicroFont(1 0) + characterFont * 8 - 256
                        \
                        \ which simplifies to this, as (1 0) = 256:
                        \
                        \   characterFont * 8 + bbcMicroFont(1 0) - (1 0)
                        \
                        \ so that's what we calculate now, putting the address
                        \ in characterFont(1 0)
                        \
                        \ Note that the low byte of bbcMicroFont(1 0) is zero as
                        \ the character set starts on a page boundary, so we can
                        \ omit the low byte from the calculation

 LDA #0                 \ Set characterFont(1 0) =   characterFont * 8
 ASL characterFont      \                          + bbcMicroFont(1 0) - (1 0)
 ROL A
 ASL characterFont
 ROL A
 ASL characterFont
 ROL A
 CLC
 ADC #HI(bbcMicroFont-1)
 STA characterFont+1

 INC osword10Block      \ We want to copy the character definition into the
 BNE font1              \ parameter block from offset 1, so increment the
 INC osword10Block+1    \ address in osword10Block(1 0) so it points to the
                        \ location where we store the result

.font1

 LDY #7                 \ We now copy the eight bytes from the character
                        \ definition into the parameter block, so set a byte
                        \ counter in Y for eight bytes

.font2

 LDA (characterFont),Y  \ Copy the Y-th byte from the character definition into
 STA (osword10Block),Y  \ the Y-th byte from offset 1 in the parameter block

 DEY                    \ Decrement the byte counter

 BPL font2              \ Loop back until we have copied all eight bytes

 RTS                    \ Return from the subroutine

