\ ******************************************************************************
\
\ THE SENTINEL FIREBIRD DISK LOADER SOURCE (PART 2 of 2)
\
\ The Sentinel was written by Geoff Crammond and is copyright Firebird 1986
\
\ The code on this site has been reconstructed from a disassembly of the
\ original game binaries
\
\ The commentary is copyright Mark Moxon, and any misunderstandings or mistakes
\ in the documentation are entirely my fault
\
\ The terminology and notations used in this commentary are explained at
\ https://thesentinel.bbcelite.com/terminology
\
\ The deep dive articles referred to in this commentary can be found at
\ https://thesentinel.bbcelite.com/deep_dives
\
\ ------------------------------------------------------------------------------
\
\ This source file contains the second of two disk loaders for the Commodore 64
\ version of The Sentinel. It loads the disk protection code in GMA3 (which gets
\ disabled in this version). Then it runs the game loader to load the game data,
\ before loading the two game binaries and starting the game. ???
\
\ ------------------------------------------------------------------------------
\
\ This source file produces the following binary file:
\
\   * gma1.bin
\
\ ******************************************************************************

 INCLUDE "versions/c64/1-source-files/main-sources/the-sentinel-build-options.asm"

 _GMA86                 = (_VARIANT = 1)

\ ******************************************************************************
\
\ Configuration variables
\
\ ******************************************************************************

 CODE% = &C000          \ The address where the code will be run

 LOAD% = &C000          \ The address where the code will be loaded

 S% = &C0CB             \ The entry point in the LOCODE file (GMA5) ???

 L1 = &0001             \ The 6510 input/output port register, which we can use
                        \ to configure the Commodore 64 memory layout (see page
                        \ 260 of the Programmer's Reference Guide)

 VIC = &D000            \ Registers for the VIC-II video controller chip, which
                        \ are memory-mapped to the 46 bytes from &D000 to &D02E
                        \ (see page 454 of the Programmer's Reference Guide)

 KERNALSCINIT = &FF81   \ The Kernal function to initialise the VIC-II

 KERNALRESTOR = &FF8A   \ The Kernal function to restore the vector table at
                        \ &0314 to &0333 with the default values

 KERNALSETLFS = &FFBA   \ The Kernal function to set the logical, first, and
                        \ second addresses for file access

 KERNALSETNAM = &FFBD   \ The Kernal function to set a filename

 KERNALSETMSG = &FF90   \ The Kernal function to control Kernal messages

 KERNALCHROUT = &FFD2   \ The Kernal function to print characters

 KERNALGETIN = &FFE4    \ The Kernal function to read a byte from the default
                        \ input

 KERNALCLALL = &FFE7    \ The Kernal function to clear the file table

 KERNALLOAD = &FFD5     \ The Kernal function to load a file from a device

\ ******************************************************************************
\
\       Name: ZP
\       Type: Workspace
\    Address: &0000 to &0003
\   Category: Workspaces
\    Summary: Lots of important variables are stored in the zero page workspace
\             as it is quicker and more space-efficient to access memory here
\
\ ******************************************************************************

 ORG &0000              \ Set the assembly address to &0000

.ZP

 SKIP 2                 \ These two bytes control the 6510 processor port

.P

 SKIP 2                 \ Temporary storage, used in a number of places

\ ******************************************************************************
\
\ THE SENTINEL GMA1 LOADER
\
\ ******************************************************************************

 ORG CODE% - 2          \ Add a two-byte PRG header to the start of the file
 EQUW LOAD%             \ that contains the load address

\ ******************************************************************************
\
\       Name: The Sentinel GMA loader (Part 1 of 3)
\       Type: Subroutine
\   Category: Loader
\    Summary: Skip past the table of track and sector numbers if present
\
\ ******************************************************************************

 JMP load1              \ Jump to part 2 of the loader, skipping the table of
                        \ track and sector numbers

\ ******************************************************************************
\
\       Name: trackSector
\       Type: Variable
\   Category: Loader
\    Summary: Track and sector numbers for all the files on the disk, for use in
\             the fast loader
\
\ ******************************************************************************

.trackSector

 EQUB &00, &00          \ Track and sector for the "B" file

 EQUB &11, &04          \ Track and sector for the "GM1" file

 EQUB &11, &01          \ Track and sector for the "GMA2" file

 EQUB &11, &02          \ Track and sector for the "GMA3" file

 EQUB &13, &00          \ Track and sector for the "GMA4" file

 EQUB &FF               \ End of list marker

\ ******************************************************************************
\
\       Name: The Sentinel GMA loader (Part 2 of 3)
\       Type: Subroutine
\   Category: Loader
\    Summary: Offer the option of a fast loader
\
\ ******************************************************************************

.load1

 LDA #%00000000         \ Call the Kernal's SETMSG function to set the system
 JSR KERNALSETMSG       \ error display switch as follows:
                        \
                        \   * Bit 6 clear = do not display I/O error messages
                        \
                        \   * Bit 7 clear = do not display system messages
                        \
                        \ This ensures that any file system errors are hidden

 LDA #&FF               \ Set the high byte of the execution address of STOP to
 STA &0329              \ &FF, from the default &F6ED to &FFED
                        \
                        \ The address &FFED in the Kernal ROM simply returns
                        \ without doing anything, so this effectively disables
                        \ the RUN/STOP key

 JSR OfferFastLoader    \ Ask whether we want to use the fast loader, and if we
                        \ do, configure it to intercept the Kernal functions for
                        \ loading files

 JSR fast46a            \ ???

 JSR fast47             \ ???

 LDA #2                 \ Call LoadGMAFile to load the GMA2 file, which contains
 JSR LoadGMAFile        \ the disk copy protection

 LDA #&7B               \ Store the value of &7B on the stack ???
 NOP
 PHA

\ ******************************************************************************
\
\       Name: The Sentinel GMA loader (Part 3 of 3)
\       Type: Subroutine
\   Category: Loader
\    Summary: Load the GMA3 and GMA4 binaries and start the game
\
\ ******************************************************************************

 LDA #3                 \ Call LoadGMAFile to load the GMA3 file, which contains
 JSR LoadGMAFile        \ the first block of game code

 LDA #4                 \ Call LoadGMAFile to load the GMA4 file, which contains
 JSR LoadGMAFile        \ the second block of game code

 PLA                    \ Retrieve the value of X from the stack ???
 TAX

 JSR SetUpFastLoader    \ Call SetUpFastLoader to set up the fast loader, so
                        \ that calls to the Kernal's file functions use the fast
                        \ loader routines instead of the built-in functions

 LDX #&30               \ ???
 LDY #&FD
 CLC
 STX &00C3
 STY &00C4

 LDY #&1F

.load2

 LDA &0314,Y

 BCS load3

 LDA (&00C3),Y

.load3

 STA &0314,Y

 DEY

 BPL load2

 JSR KERNALCLALL        \ Call the Kernal's CLALL function to clear the file
                        \ table and close any open files

 JMP S%                 \ Jump to S% in the GMA5 game binary we just loaded, to
                        \ finally start the game

\ ******************************************************************************
\
\       Name: LoadGMAFile
\       Type: Subroutine
\   Category: Loader
\    Summary: Load a specific GMA file
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The number of the GMA file to load
\
\                         * For the GMA85 NTSC variant: as an ASCII character
\
\                         * For the GMA86 PAL variant: as an integer
\
\ ******************************************************************************

.LoadGMAFile

 JSR SetUpGMAFile       \ Configure the filename parameters to load the GMA file
                        \ whose number is in A

 LDA #1                 \ Call the Kernal's SETLFS function to set the file
 LDX #8                 \ parameters as follows:
 LDY #1                 \
 JSR KERNALSETLFS       \   * A = logical number 1
                        \
                        \   * X = device number 8 (disk)
                        \
                        \   * Y = secondary address 1

 LDA #0                 \ Call the Kernal's LOAD function to load the GMA file
 JSR KERNALLOAD         \ as follows:
                        \
                        \   * A = 0 to initiate a load operation
                        \
                        \ So this loads the specified GMA file from disk

 RTS                    \ Return from the subroutine

\ ******************************************************************************
\
\       Name: SetUpGMAFile
\       Type: Subroutine
\   Category: Loader
\    Summary: Configure the filename parameters to load a specific GMA file
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The number of the GMA file to load
\
\                         * For the GMA85 NTSC variant: as an ASCII character
\
\                         * For the GMA86 PAL variant: as an integer
\
\ ******************************************************************************

.SetUpGMAFile

 TAX                    \ Copy the number of the GMA file into X

 CMP #10                \ ???
 BCC setp1
 ADC #'7'

.setp1

 CLC                    \ Add X to the ASCII for '0' to turn 3, 4 or 5 into
 ADC #'0'               \ ASCII characters "3", "4" or "5"

 STA fileNumber         \ Store the ASCII file number in fileNumber so the
                        \ filename gets set to GMA3, GMA4 or GMA5

 TXA                    \ Set X = X * 2
 ASL A                  \
 TAX                    \ so we can use X as an index into the trackSector
                        \ table, which has two bytes per entry

 LDA trackSector,X      \ Modify the code at mod1 and mod2 with the track
 STA mod1+1             \ and sector numbers for file X, so the fast loader
 LDA trackSector+1,X    \ knows where to find the file on disk
 STA mod2+1

 LDX #LO(filename)      \ Call SETNAM to set the filename parameters as follows:
 LDY #HI(filename)      \
 LDA #4                 \   * A = filename length of 4
 JSR KERNALSETNAM       \
                        \   * (Y X) = address of filename
                        \
                        \ So this sets the filename to "GMA*" where "*" is the
                        \ number passed to the subroutine in A

 RTS                    \ Return from the subroutine

\ ******************************************************************************
\
\       Name: filename
\       Type: Variable
\   Category: Loader
\    Summary: The GMA filename used to load the game files, buried in a message
\             from GMA, the author of the loader
\
\ ******************************************************************************

.filename

 EQUS "GMA"

.fileNumber

 EQUS " "

 EQUS " WAS HERE 1986 OK"

\ ******************************************************************************
\
\       Name: SetUpFastLoader
\       Type: Subroutine
\   Category: Loader
\    Summary: Set up the fast loader so that calls to the Kernal's file
\             functions use the fast loader routines instead
\
\ ------------------------------------------------------------------------------
\
\ This routine implements a fast loader that intercepts the Kernal's file
\ functions to provide a faster load experience than the default system does.
\
\ As this code isn't really game-specific and is only run if you choose the
\ optional fast loader, I haven't added any commentary.
\
\ ******************************************************************************

.SetUpFastLoader

 LDA ZP+1
 PHA
 AND #&FE
 STA ZP+1
.CC0AB
 TXA
.sub_CC0AC
LC0AD = sub_CC0AC+1
LC0AE = sub_CC0AC+2
 EOR &0D00
.sub_CC0AF
LC0B0 = sub_CC0AF+1
LC0B1 = sub_CC0AF+2
 STA &0D00
 INC LC0AD
 INC LC0B0
 BNE CC0AB
 INC LC0AE
 INC LC0B1
 LDA LC0AE
 CMP #&40
 BNE CC0AB
 PLA
 STA ZP+1
 RTS

.CC0CB
 LDA #4
 STA &0288
 JMP &3F00

.sub_CC0D3
 JSR fast47
 JSR fast46
 RTS

.CC0DA
 LDA #6
 STA &0031
 JSR &F50A
.CC0E1
 BVC CC0E1
 CLV
 LDA &1C01
 STA &0600,Y
 INY
 BNE CC0E1
 LDY #&BA
.CC0EF
 BVC CC0EF
 CLV
 LDA &1C01
 STA &0100,Y
 INY
 BNE CC0EF
 JSR &F8E0
 LDA &0038
 CMP &0047
 BEQ CC108
 LDA #4
 BNE CC147

.CC108
 JSR &F5E9
 CMP &003A
 BEQ CC113
 LDA #5
 BNE CC147

.CC113
 LDA &0601
 STA &0007
 LDY #2
 LDX #&FF
 LDA &0600
 BEQ CC124
 STX &0601
.CC124
 INC &0601
.loop_CC127
 LDX &0600,Y
 CPX #1
 BNE CC131
 JSR &0382
.CC131
 JSR &0382
 INY
 CPY &0601
 BNE loop_CC127
 LDA &0600
 BEQ CC14D
 CMP &0006
 STA &0006
 BEQ CC14A
 LDA #1
.CC147
 JMP &F969

.CC14A
 JMP &0304

.CC14D
 LDX #1
 JSR &0382
 LDX #2
 JSR &0382
 LDA #&7F
 JMP &F969

.loop_CC15C
 BIT &1800
 BPL loop_CC15C
 LDA #&10
 STA &1800
.loop_CC166
 BIT &1800
 BMI loop_CC166
 TXA
 LSR A
 LSR A
 LSR A
 LSR A
 STA &1800
 ASL A
 AND #&0F
 NOP
 STA &1800
 TXA
 AND #&0F
 NOP
 STA &1800
 ASL A
 AND #&0F
 NOP
 STA &1800
 LDA #&0F
 NOP
 NOP
 STA &1800
 RTS

 JSR &D042
.mod1
 LDA #&FF
 STA &0006
.mod2
 LDA #&FF
 STA &0007
.loop_CC19B
 LDA #&E0
 STA ZP
.loop_CC19F
 LDA ZP
 BMI loop_CC19F
 CMP #&7F
 BEQ CC1A9
 BCC loop_CC19B
.CC1A9
 JMP &D048

.fast21
 LDA #&0F
 STA &DD00
.loop_CC1B1
 LDA &DD00
 BPL loop_CC1B1
.loop_CC1B6
 LDA &D012
 CMP #&31
 BCC CC1C3
 AND #6
 CMP #2
 BEQ loop_CC1B6
.CC1C3
 LDA #7
 STA &DD00
 NOP
 NOP
 NOP
 NOP
 NOP
 NOP
 NOP
 NOP
 NOP
 NOP
 NOP
 LDX &DD00
 LDA &0100,X
 NOP
 LDX &DD00
 ORA &0108,X
 NOP
 LDX &DD00
 ORA &0110,X
 NOP
 LDX &DD00
 ORA &0118,X
 RTS

 LDA #0
 STA &0043
.CC1F3
 JSR fast43
 LDA #&57
 JSR &EDDD
 LDA &0043
 JSR &EDDD
 LDA #3
 JSR &EDDD
 LDA #&20
 JSR &EDDD
 LDY &0043
 CLC
 LDA &0043
 ADC #&20
 STA &0043
.loop_CC213
 LDA CC0DA,Y
 JSR &EDDD
 INY
 CPY &0043
 BNE loop_CC213
 JSR &FFCC
 LDA &0043
 CMP #&D2
 BCC CC1F3
 JSR fast43
 LDA #&45
 JSR &EDDD
 LDA #&B6
 JSR &EDDD
 LDA #3
 JSR &EDDD
 JSR &FFCC
 LDA &DD00
 AND #7
 STA &0044
 ORA #8
 STA &0043
 SEI
 LDA ZP+1
 PHA
 AND #&FD
 STA ZP+1
 JSR fast44
 LDY #0
.CC254
 JSR sub_CC30A
 JSR fast21
 CMP #1
 BNE CC265
 JSR fast21
 CMP #1
 BNE CC26E
.CC265
 STA (&00AE),Y
 INY
 BNE CC254
 INC &00AF
 BNE CC254
.CC26E
 LDA &0044
 STA LC32F
 PLA
 STA ZP+1
 JSR &F646
.loop_CC279
 LDA &D011
 BPL loop_CC279
 JSR &FDA3
 LDA &DD00
 AND #&FF
 ORA LC32F
 STA &DD00
 RTS

.fast43
 LDA #0
 JSR KERNALSETNAM
 LDA #&0F
 TAY
 LDX #8
 JSR KERNALSETLFS
 JSR &FFC0
 LDX #&0F
 JSR &FFC9
 LDA #&4D
 JSR KERNALCHROUT
 LDA #&2D
 JSR KERNALCHROUT
 RTS

.fast44
 JSR fast21
 STA &00AE
 STA &032C
 CMP #1
 BNE CC2BC
 JSR fast21
.CC2BC
 JSR fast21
 STA &00AF
 STA &032D
 RTS

.fast46
 LDA #&EF
 STA &0330
 LDA #&C1
 STA &0331
.fast46a
 LDA #&DA
 STA &032A
 LDA #&C2
 STA &032B
 RTS

 PHP
 SEI
 LDA ZP+1
 PHA
 AND #&FD
 ORA #5
 STA ZP+1
 JSR fast21
 TAY
 PLA
 STA ZP+1
 TYA
 PLP
 RTS

.fast47
 LDX #0
 LDY #0
.loop_CC2F3
 LDA #8
 STA LC32F
 LDA fastTrackSector,X
.loop_CC2FB
 STA &0100,Y
 INY
 DEC LC32F
 BNE loop_CC2FB
 INX
 CPX #&1C
 BCC loop_CC2F3
 RTS

.sub_CC30A
 LDA &D012
 AND #8
 STA &D020
 RTS

\ ******************************************************************************
\
\       Name: fastTrackSector
\       Type: Variable
\   Category: Loader
\    Summary: A track and sector table for use by the fast loader
\
\ ******************************************************************************

.fastTrackSector

 EQUB &A0, &50
 EQUB &0A
 EQUB &05, &00
 EQUB &00
 EQUB &00
 EQUB &00
 EQUB &20, &10, &02
 EQUB &01, &FF
 EQUB &FF
 EQUB &FF
 EQUB &FF
 EQUB &80
 EQUB &40
 EQUB &08
 EQUB &04
 EQUB &FF
 EQUB &FF
 EQUB &FF
 EQUB &FF
 EQUB &00
 EQUB &00
 EQUB &00
 EQUB &00

.LC32F

 EQUB &FF

\ ******************************************************************************
\
\       Name: OfferFastLoader
\       Type: Subroutine
\   Category: Loader
\    Summary: Offer the option of using the fast loader, if we haven't already,
\             and set up the fast loader if it is chosen
\
\ ******************************************************************************

.OfferFastLoader

 LDA VIC+&11            \ Loop back to OfferFastLoader until bit 7 of VIC-II
 BPL OfferFastLoader    \ register &11 (control register 1) is set
                        \
                        \ Bit 7 of register &11 contains the top bit of the
                        \ current raster line (which is a 9-bit value), so this
                        \ waits until the raster has reached at least line 256

 LDA #2                 \ Set VIC register &20 to set the border colour to the
 STA VIC+&20            \ colour number in bits 0-3 (i.e. colour 2, red)

 STA VIC+&21            \ Set VIC register &21 to set the background colour to
                        \ the colour number in bits 0-3 (i.e. colour 2, red)

 LDA fastLoaderOffered  \ If fastLoaderOffered is non-zero then we have already
 BNE setf2              \ asked about the fast loader, so jump to setf2 to skip
                        \ the following and go straight to the loading screen
                        \ (so we don't ask twice)

 INC fastLoaderOffered  \ Set fastLoaderOffered to 1 to record that we have
                        \ asked about the fast loader

 LDA #LO(loaderScreens) \ Set P(1 0) = loaderScreens
 STA &0003
 LDA #HI(loaderScreens)
 STA &0004

 JSR PrintString        \ Print the first string from loaderScreens, which
                        \ clears the screen and prints the "FAST LOADER? (Y/N)"
                        \ prompt

.setf1

 JSR KERNALGETIN        \ Call the Kernal's GETIN function to fetch a key press
                        \ from the keyboard

 CMP #'N'               \ If "N" was pressed then jump to setf2 to skip the fast
 BEQ setf2              \ loader setup and stick to the standard load routines

 CMP #'Y'               \ If "Y" was not pressed then loop back to setf1 to wait
 BNE setf1              \ for another key press

                        \ If we get here then "Y" was pressed, so we need to set
                        \ up the fast loader

 JSR sub_CC0D3          \ ???

.setf2

 LDA #&23               \ ???
 STA &0003
 LDA #&C4
 STA &0004

                        \ Fall through into PrintString to display the "LOADING
                        \ SENTRY" screen ???

\ ******************************************************************************
\
\       Name: PrintString
\       Type: Subroutine
\   Category: Loader
\    Summary: Print the null-terminated string at ??? in loaderScreens
\
\ ******************************************************************************

.PrintString

 LDY #0                 \ ???

.prin1

 LDA (&0003),Y          \ ???

 BEQ prin2              \ If it is zero then we have reached the end of the
                        \ string, so jump to prin2

 JSR KERNALCHROUT       \ Call the Kernal's CHROUT function to print the
                        \ character in A

 INY                    \ Increment Y to point to the next character

 BNE prin1              \ Loop back to print the next character (this BNE is
                        \ effectively a JMP as Y is never zero

.prin2

 RTS                    \ Return from the subroutine

\ ******************************************************************************
\
\       Name: fastLoaderOffered
\       Type: Variable
\   Category: Loader
\    Summary: A flag to record whether we have already asked whether to use the
\             fast loader, so we don't ask twice
\
\ ******************************************************************************

.fastLoaderOffered

 EQUB 0                 \ A flag to record the status of the fast loader:
                        \
                        \   * 0 = we have not asked about the fast loader
                        \
                        \   * 1 = we have already asked about the fast loader

\ ******************************************************************************
\
\       Name: loaderScreens
\       Type: Variable
\   Category: Loader
\    Summary: PETSCII codes for clearing the screen and displaying the fast
\             loader prompt and loading screens
\
\ ******************************************************************************

.loaderScreens

 EQUB &93               \ Clear screen

 EQUB &96               \ Set pink text

 EQUB &8E               \ Upper case character set

 EQUB &08               \ Disable SHIFT-C=

 EQUS "PBJ    "
 EQUS "       "
 EQUS "       "
 EQUS "       "
 EQUS "       "

 EQUS "GMA86"

 EQUB &11, &11, &11     \ 9 x cursor down
 EQUB &11, &11, &11
 EQUB &11, &11, &11

 EQUB &9E               \ Set yellow text

 EQUS " DO YOU WANT TO USE"
 EQUB 13
 EQUB 13
 EQUS " THE FAST LOADER? (Y/N)"
 EQUB 13
 EQUB 13
 EQUB 13
 EQUB 13
 EQUS " THE FAST LOAD OPTION WILL"
 EQUB 13
 EQUS " ONLY WORK ON PERFECTLY"
 EQUB 13
 EQUS " ALIGNED DISK DRIVES."

 EQUB 0                 \ Terminate string 1 for PrintString

.loaderScreen2

 EQUB &93               \ Clear screen

 EQUB &96               \ Set pink text

 EQUB &8E               \ Upper case character set

 EQUB &08               \ Disable SHIFT-C=

 EQUS "PBJ    "
 EQUS "       "
 EQUS "       "
 EQUS "       "
 EQUS "       "

 EQUS "GMA87"

 EQUB &11, &11, &11     \ 9 x cursor down
 EQUB &11, &11, &11
 EQUB &11, &11, &11

 EQUB &9E               \ Set yellow text

 EQUS "       "
 EQUS "       "
 EQUS "LOADING"
 EQUB 13
 EQUB 13
 EQUS "       "
 EQUS "       "
 EQUS "SENTRY.  "
 EQUB 13
 EQUB 13

 EQUB 0                 \ Terminate string 2 for PrintString

\ ******************************************************************************
\
\ Save gma1.bin
\
\ ******************************************************************************

 SAVE "versions/c64/3-assembled-output/gma1.bin", CODE%-2, P%, LOAD%
