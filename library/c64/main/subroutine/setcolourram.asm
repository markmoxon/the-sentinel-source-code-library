\ ******************************************************************************
\
\       Name: SetColourRAM
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set the 1000 bytes of colour RAM at &D800 to the colour in A, to
\             define logical colour 3 in multicolour text mode 
\
\ ******************************************************************************

.SetColourRAM

 LDX #0                 \ We reset the 1000 bytes of colour RAM by writing to
                        \ all 1024 bytes between &D800 and &DBFF, so set a byte
                        \ counter in X to count 256 bytes

.sram1

 STA COLOUR_RAM,X       \ Set the X-th byte of the first page of colour RAM

 STA COLOUR_RAM+&100,X  \ Set the X-th byte of the second page of colour RAM

 STA COLOUR_RAM+&200,X  \ Set the X-th byte of the third page of of colour RAM

 STA COLOUR_RAM+&300,X  \ Set the X-th byte of the fourth page of of colour RAM

 DEX                    \ Decrement the byte counter

 BNE sram1              \ Loop back until we have set all 4 * 256 bytes

 RTS                    \ Return from the subroutine

