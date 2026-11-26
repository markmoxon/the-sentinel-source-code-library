\ ******************************************************************************
\
\ THE SENTINEL FIREBIRD GMA2 SOURCE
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
\ This source file contains the disk protection code in GMA2 (which gets
\ disabled in this version).
\
\ ------------------------------------------------------------------------------
\
\ This source file produces the following binary file:
\
\   * gma2.bin
\

\ ******************************************************************************

 INCLUDE "versions/c64/1-source-files/main-sources/the-sentinel-build-options.asm"

 _GMA86                 = (_VARIANT = 1)

\ ******************************************************************************
\
\ Configuration variables
\
\ ******************************************************************************

 CODE% = &C800          \ The address where the code will be run

 LOAD% = &C800          \ The address where the code will be loaded

 L0 = &0000             \ The 6510 processor port data direction register (see
                        \ page 260 of the Programmer's Reference Guide)


 KERNALSETLFS = &FFBA   \ The Kernal function to set the logical, first, and
                        \ second addresses for file access

 KERNALSETNAM = &FFBD   \ The Kernal function to set a filename

 KERNALOPEN = &FFC0     \ The Kernal function to open a logical file

 KERNALCHKOUT = &FFC9   \ The Kernal function to open a file

 KERNALCLRCHN = &FFCC   \ The Kernal function to clear I/O channels

 KERNALCHROUT = &FFD2   \ The Kernal function to print characters

 KERNALGETIN = &FFE4    \ The Kernal function to read a byte from the default
                        \ input

\ ******************************************************************************
\
\ ELITE GMA2 LOADER
\
\ ******************************************************************************

 ORG CODE% - 2          \ Add a two-byte PRG header to the start of the file
 EQUW LOAD%             \ that contains the load address

\ ******************************************************************************
\
\       Name: The Sentinel GMA2 loader
\       Type: Subroutine
\   Category: Loader
\    Summary: Implement copy protection
\
\ ******************************************************************************

 LDA #0
 STA &00FB
 LDA #3
 STA &00FC
 LDA #&8C
 STA &00FD
 LDA #&C8
 STA &00FE

.prot1

 JSR prot4
 LDA #&57
 JSR KERNALCHROUT
 LDA &00FB
 JSR KERNALCHROUT
 LDA &00FC
 JSR KERNALCHROUT
 LDA #&20
 JSR KERNALCHROUT
 LDX #&20
 LDY #0
 CLC
 LDA &00FB
 ADC #&20
 STA &00FB
 LDA #0
 ADC &00FC
 STA &00FC

.prot2

 LDA (&00FD),Y
 JSR KERNALCHROUT
 INC &00FD
 BNE prot3
 INC &00FE

.prot3

 DEX
 BNE prot2
 JSR KERNALCLRCHN
 LDA &00FB
 CMP #&B5
 LDA &00FC
 SBC #3
 BCC prot1
 JSR prot4
 LDA #&45
 JSR KERNALCHROUT
 LDA #&97
 JSR KERNALCHROUT
 LDA #3
 JSR KERNALCHROUT
 JSR KERNALCLRCHN
 JSR KERNALGETIN
 RTS

.prot4

 LDA #0
 JSR KERNALSETNAM
 LDA #&0F
 TAY
 LDX #8
 JSR KERNALSETLFS
 JSR KERNALOPEN
 LDX #&0F
 JSR KERNALCHKOUT
 LDA #&4D
 JSR KERNALCHROUT
 LDA #&2D
 JSR KERNALCHROUT
 RTS

 LDA &1C00
 AND #&9F
 STA &1C00
 LDY #&5A

.prot5

 DEY
 BNE prot6
 LDA #2
 JMP &F969

.prot6

 BIT &1C00
 BMI prot6
 LDA &1C01
 CLV
 LDX #4

.prot7

 BVC prot7
 CLV
 LDA &1C01
 STA &0500,X
 DEX
 BPL prot7
 CMP #&A9
 BNE prot5
 LDA &0504
 CMP #&69
 BNE prot5
 LDY #0

.prot8

 BIT &1C00
 BMI prot8
 LDX #0

.prot9

 INX
 BIT &1C00
 BPL prot9
 TXA
 STA &0500,Y
 INY
 CPY #&0A
 BNE prot8
 LDX #2

.prot10

 LDA &0500,X
 CMP &0501
 ROL &050A
 INX
 CPX #&0A
 BNE prot10
 LDX &050A

.prot11

 BIT &1800
 BPL prot11
 LDA #&10
 STA &1800

.prot12

 BIT &1800
 BMI prot12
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
 LDA #1
 JMP &F969

 LDA #&26
 STA &0006
 LDA #1
 STA &0007
 JSR &C118
 LDA #&E0
 STA L0

.prot13

 LDA L0
 BMI prot13
 CMP #2
 BCC prot14
 JMP &03AE

 JSR &C12C

.prot14

 RTS

\ ******************************************************************************
\
\ Save gma2.bin
\
\ ******************************************************************************

 SAVE "versions/c64/3-assembled-output/gma2.bin", CODE%-2, P%, LOAD%
