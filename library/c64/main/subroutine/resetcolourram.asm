\ ******************************************************************************
\
\       Name: ResetColourRAM
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set the 1000 bytes of colour RAM at &D800 to 13, so that logical
\             colour 3 in multicolour text mode is colour 13 (light green)
\
\ ******************************************************************************

.ResetColourRAM

 LDX #0                 \ We reset the 1000 bytes of colour RAM by writing to
                        \ all 1024 bytes between &D800 and &DBFF, so set a byte
                        \ counter in X to count 256 bytes

 LDA #13                \ Set A = 13 so we set colour RAM to the colour number
                        \ in bits 0-3 (i.e. colour 13, light green)

.cram1

 STA COLOUR_RAM,X       \ Set the X-th byte of the first page of colour RAM

 STA COLOUR_RAM+&100,X  \ Set the X-th byte of the second page of colour RAM

 STA COLOUR_RAM+&200,X  \ Set the X-th byte of the third page of of colour RAM

 STA COLOUR_RAM+&300,X  \ Set the X-th byte of the fourth page of of colour RAM

 DEX                    \ Decrement the byte counter

 BNE cram1              \ Loop back until we have reset all 4 * 256 bytes

 RTS                    \ Return from the subroutine

