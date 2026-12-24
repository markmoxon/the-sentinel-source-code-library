\ ******************************************************************************
\
\       Name: ConfigureMachine
\       Type: Subroutine
\   Category: Setup
\    Summary: Configure the memory layout, set the interrupt handlers, install
\             the OS routine handlers, configure sound, set up the screen mode
\
\ ******************************************************************************

.ConfigureMachine

 SEI                    \ Disable interrupts while we configure the 6510 port
                        \ registers, VIC-II, SID and CIA chips, and set up
                        \ various vectors

 LDA #%00101111         \ Set the 6510 processor port data direction register to
 STA L0                 \ the default, so bits 0 to 3 and bit 5 of L1 are output
                        \ bits and bit 4 is an input bit

 LDA #%00110101         \ Set bits 0 to 2 of the 6510 port register at location
 STA L1                 \ L1 to %101 to set the input/output port to the
                        \ following:
                        \
                        \   * LORAM = 1
                        \   * HIRAM = 0
                        \   * CHAREN = 1
                        \
                        \ This sets the entire 64K memory map to RAM except for
                        \ the I/O memory map at $D000-$DFFF, which gets mapped
                        \ to registers in the VIC-II video controller chip, the
                        \ SID sound chip, the two CIA I/O chips, and so on
                        \
                        \ We also set bits 4 and 5 to close the cassette switch
                        \ and switch off the cassette motor, so this disables
                        \ the cassette player
                        \
                        \ See the memory map at the top of page 264 in the
                        \ "Commodore 64 Programmer's Reference Guide", published
                        \ by Commodore

 LDA #LO(IgnoreNMIs)    \ Set the NMI interrupt service hardware vector at $FFFA
 STA &FFFA              \ to point to the IgnoreNMIs routine, which acknowledges
 LDA #HI(IgnoreNMIs)    \ NMI interrupts and ignores them
 STA &FFFB

 LDA #LO(IgnoreIRQs)    \ Set the IRQ interrupt service hardware vector at $FFFE
 STA &FFFE              \ to point to the IgnoreIRQs routine, which acknowledges
 LDA #HI(IgnoreIRQs)    \ NMI interrupts and ignores them (we set up the game's
 STA &FFFF              \ interrupt handler in HandleIRQ when we have finished
                        \ setting up the machine)

                        \ We now insert six JMP instructions into high memory,
                        \ overwriting the existing Kernal API vectors as we
                        \ don't use them
                        \
                        \ The results enable us to call the following from the
                        \ game code:
                        \
                        \   * JSR IRQHandlerSID1 will call HandleSID1
                        \
                        \   * JSR IRQHandlerSID2 will call HandleSID2
                        \
                        \   * JSR OSWRCH will call HandleOSWRCH
                        \
                        \   * JSR OSRDCH will call HandleOSRDCH
                        \
                        \   * JSR OSWORD will call HandleOSWORD
                        \
                        \   * JSR OSBYTE will call HandleOSBYTE
                        \
                        \ The addresses for the four OS calls match those in the
                        \ BBC Micro's operating sytem, so we can keep the BBC
                        \ Micro's code unchanged and the OS calls will still
                        \ work
                        \
                        \ For example, OSBYTE is set to &FFF4, so JSR OSBYTE is
                        \ the same as JSR &FFF4, and the following code injects
                        \ a JMP HandleOSBYTE instruction at &FFF4, so wherever
                        \ we have a JSR OSBYTE call in the code, it ends up
                        \ calling HandleOSBYTE, which can implement the relevant
                        \ OSBYTE call on the Commodore 64
                        \
                        \ The two SID calls don't replace BBC Micro operating
                        \ system calls, but they use the same JMP instruction
                        \ approach

 LDA #LO(HandleSID2)    \ Set the jump address for calls to JSR IRQHandlerSID2
 STA IRQHandlerSID2+1   \ to the HandleSID2 routine
 LDA #HI(HandleSID2)
 STA IRQHandlerSID2+2

 LDA #LO(HandleSID1)    \ Set the jump address for calls to JSR IRQHandlerSID1
 STA IRQHandlerSID1+1   \ to the HandleSID1 routine
 LDA #HI(HandleSID1)
 STA IRQHandlerSID1+2

 LDA #LO(HandleOSWRCH)  \ Set the jump address for calls to JSR OSWRCH to the
 STA OSWRCH+1           \ HandleOSWRCH routine
 LDA #HI(HandleOSWRCH)
 STA OSWRCH+2

 LDA #LO(HandleOSRDCH)  \ Set the jump address for calls to JSR OSRDCH to the
 STA OSRDCH+1           \ HandleOSRDCH routine
 LDA #HI(HandleOSRDCH)
 STA OSRDCH+2

 LDA #LO(HandleOSWORD)  \ Set the jump address for calls to JSR OSWORD to the
 STA OSWORD+1           \ HandleOSWORD routine
 LDA #HI(HandleOSWORD)
 STA OSWORD+2

 LDA #LO(HandleOSBYTE)  \ Set the jump address for calls to JSR OSBYTE to the
 STA OSBYTE+1           \ HandleOSBYTE routine
 LDA #HI(HandleOSBYTE)
 STA OSBYTE+2

 LDA #&4C               \ Set the six addresses to JMP instructions by inserting
 STA IRQHandlerSID2     \ opcode &4C before each address, so a JSR OSBYTE call
 STA IRQHandlerSID1     \ will execute a JMP HandleOSBYTE instruction, for
 STA OSWRCH             \ example
 STA OSRDCH
 STA OSWORD
 STA OSBYTE

 LDA #%00000001         \ Set bit 0 of VIC register &1A and clear bits 1-3 to
 STA VIC+&1A            \ configure the following interrupts:
                        \
                        \   * Bit 0 = enable raster interrupt
                        \
                        \   * Bit 1 = disable sprite-background collision
                        \             interrupt
                        \
                        \   * Bit 2 = disable sprite-sprite collision interrupt
                        \
                        \   * Bit 3 = disable light pen interrupt

 LDA #%11111111         \ Write a set bit to every bit in VIC register &19 to
 STA VIC+&19            \ acknowledge all interrupts that are pending
                        \
                        \ Interrupts are acknowledged by writing a set bit to
                        \ VIC register &19 in each bit position that corresponds
                        \ to the interrupt to be cleared (the raster interrupt
                        \ is in bit 0, for example)
                        \
                        \ VIC register &19 contains a set bit for each pending
                        \ interrupt, as well as bit 7 which is set if there is
                        \ at least one pending interrupt
                        \
                        \ We can therefore acknowledge all interrupts by writing
                        \ the contents of the register back to itself, with bit
                        \ 7 explicitly set to clear the bit 7 latch as well

 LDA #%01111111         \ Set CIA1 register &0D to disable all CIA1 interrupts
 STA CIA1+&0D

 STA CIA2+&0D           \ Set CIA2 register &0D to disable all CIA2 interrupts

 LDA #%01100100         \ Write a set bit to bit 2 of VIC register &19 to
 STA VIC+&19            \ acknowledge the sprite-sprite collision interrupt

 LDA #%00011011         \ Set VIC register &11 to configure the screen control
 STA VIC+&11            \ register as follows:
                        \
                        \   * Bits 0-2 = vertical raster scroll of 3
                        \
                        \   * Bit 3 set = screen height of 25 rows
                        \
                        \   * Bit 4 set = enable screen
                        \
                        \   * Bit 5 clear = text mode
                        \
                        \   * Bit 6 clear = extended background mode off
                        \
                        \   * Bit 7 = bit 9 of raster line for interrupt

 LDA #%11011000         \ Set VIC register &11 to configure the screen control
 STA VIC+&16            \ register as follows:
                        \
                        \   * Bits 0-2 = horizontal raster scroll of 0
                        \
                        \   * Bit 3 set = screen width of 40 columns
                        \
                        \   * Bit 4 set = multicolour text mode
                        \
                        \ Bits 6 and 7 don't appear to have any effect, but they
                        \ are both set by default, so this just keeps them both
                        \ unchanged

 LDA #%00000000         \ Clear bits 0 to 7 of VIC register &15 to disable all
 STA VIC+&15            \ eight sprites

 STA VIC+&1D            \ Clear bits 0 to 7 of VIC register &1D to set all eight
                        \ sprites to be standard width

 STA VIC+&17            \ Clear bits 0 to 7 of VIC register &17 to set all eight
                        \ sprites to be standard height

 STA VIC+&25            \ Set VIC register &25 to set sprite extra colour 1 to
                        \ the colour number in bits 0-3 (i.e. colour 0, black),
                        \ for the sights sprite

 CLI                    \ Enable interrupts again

 JSR UpdateFont         \ Replace four character definitions in the BBC Micro
                        \ font with new definitions

 JSR ResetColourRAM     \ Set the 1000 bytes of colour RAM at &D800 to 13, so
                        \ that logical colour 3 in multicolour text mode is set
                        \ to colour 13 (light green)

 JSR SetScreenMemory    \ Set up screen memory so that each of the eight pages
                        \ gets filled with character numbers like this:
                        \
                        \   0, 1, 2, 3, 4, ... 252, 253, 254, 255

 JSR SetScreenAddresses \ Set the addresses of character and screen memory for
                        \ the game's multicolour text mode as follows:
                        \
                        \   * Set the VIC-II to use bank 1 (&4000 to &7FFF)
                        \
                        \   * Screen memory is from &5C00 to &5FFF
                        \
                        \   * Character memory is from &6000 to &67FF
                        \
                        \ Screen memory consists of one byte per character block
                        \ with that byte giving the number of the character
                        \ definition to display on-screen
                        \
                        \ Character memory consists of one byte character
                        \ definition for the characters that are displayed
                        \ on-screen

 LDA #%00001000         \ Set SID register &04 (the voice control register for
 STA SID+&04            \ voice 1) to control the voice as follows:
                        \
                        \   * Bit 0: 0 = voice off, release cycle
                        \
                        \   * Bit 1 clear = synchronization disabled
                        \
                        \   * Bit 2 clear = ring modulation disabled
                        \
                        \   * Bit 3 set = disable voice, reset noise generator
                        \
                        \   * Bit 4 clear = triangle waveform disabled
                        \
                        \   * Bit 5 clear = saw waveform disabled
                        \
                        \   * Bit 6 clear = square waveform disabled
                        \
                        \   * Bit 7 clear = noise waveform disabled
                        \
                        \ So this disables voice 1

 STA SID+&0B            \ Set SID register &0B (the voice control register for
                        \ voice 2) to disable voice 2

 STA SID+&12            \ Set SID register &12 (the voice control register for
                        \ voice 3) to disable voice 3

 LDA #%00001111         \ Set SID register &18 to control the sound as follows:
 STA SID+&18            \
                        \   * Bits 0-3: set the volume to 15 (maximum)
                        \
                        \   * Bit 4 clear: disable the low-pass filter
                        \
                        \   * Bit 5 clear: disable the bandpass filter
                        \
                        \   * Bit 6 clear: disable the high-pass filter
                        \
                        \   * Bit 7 clear: enable voice 3

 LDA #0                 \ Zero SID registers &15 and &16 to set the filter
 STA SID+&15            \ cut-off frequency to zero
 STA SID+&16

 STA SID+&17            \ Zero SID register &17 to set the filter control as
                        \ follows:
                        \
                        \   * Bit 0 set: voice 1 not filtered
                        \
                        \   * Bit 1 set: voice 2 not filtered
                        \
                        \   * Bit 2 set: voice 3 not filtered
                        \
                        \   * Bit 3 set: external voice not filtered
                        \
                        \   * Bits 4-7: zero filter resonance

 RTS                    \ Return from the subroutine

