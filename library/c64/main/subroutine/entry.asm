\ ******************************************************************************
\
\       Name: Entry
\       Type: Subroutine
\   Category: Setup
\    Summary: The main entry point for the game
\
\ ******************************************************************************

.Entry

 JSR ConfigureMachine   \ Call ConfigureMachine to set up the machine, ready for
                        \ a new game

 SEC                    \ Set bit 7 of gameInProgress to indicate that a game is
 ROR gameInProgress     \ not currently in progress and that we are in the title
                        \ and preview screens (so the interrupt handler doesn't
                        \ progress the game)

 SEI                    \ Disable interrupts while we update the interrupt
                        \ handler

 LDA #HI(IRQHandler)    \ Set the IRQ interrupt service hardware vector at &FFFE
 STA &FFFF              \ to point to the IRQHandler routine, so it gets called
 LDA #LO(IRQHandler)    \ to handle all IRQ interrupts during gameplay
 STA &FFFE

 CLI                    \ Re-enable interrupts

                        \ We now set up the page at SPRITES for storing the
                        \ game's four sprite definitions, so we start by zeroing
                        \ the entire page

 LDX #0                 \ Set a counter in X to count 256 bytes

 LDA #0                 \ Set A = 0 to use when zeroing the page

.entr1

 STA SPRITES,X          \ Zero the X-th byte of the page at SPRITES

 DEX                    \ Decrement the byte counter

 BNE entr1              \ Loop back until we have zeroed the whole page

                        \ We now set up the sprite pointers for when screen
                        \ memory is from &7C00 to &7FFF
                        \
                        \ The sprite pointers always live in the last eight
                        \ bytes of screen RAM, so that's from &7FF8 to &7FFF
                        \ for sprites 0 to 7
                        \
                        \ Sprite pointers are defined as the offset from the
                        \ start of the VIC-II screen bank to the start of the
                        \ sprite definitions, divided by 64
                        \
                        \ In the ConfigureMachine routine we configured the
                        \ VIC-II to use bank 1 from &4000 to &7FFF, and the
                        \ sprite definitions are at SPRITES, which is set to
                        \ &7000

 LDA #&C0               \ Set the pointer for sprite 0 to the following:
 STA &7FF8              \
                        \   &4000 + &C0 * 64 = &7000 = SPRITES + &00

 LDA #&C1               \ Set the pointer for sprite 1 to the following:
 STA &7FF9              \
                        \   &4000 + &C1 * 64 = &7040 = SPRITES + &40

 LDA #&C2               \ Set the pointer for sprite 2 to the following:
 STA &7FFA              \
                        \   &4000 + &C2 * 64 = &7080 = SPRITES + &80

 LDA #&C3               \ Set the pointer for sprite 3 to the following:
 STA &7FFB              \
                        \   &4000 + &C3 * 64 = &70C0 = SPRITES + &C0

                        \ We now create the sprite for the sights, which looks
                        \ like this, where a dot is transparent and the numbers
                        \ 1 and 2 correspond to two different colours:
                        \
                        \   00-02   . . . .  . 2 . .  . . . . 
                        \   03-05   . . . .  . 1 . .  . . . . 
                        \   06-08   . . . .  . 2 . .  . . . . 
                        \   09-0B   . . . .  . 1 . .  . . . . 
                        \   0C-0E   . . . .  . 2 . .  . . . . 
                        \   0F-11   2 1 2 1  2 1 2 1  2 1 2 .
                        \   12-14   . . . .  . 2 . .  . . . . 
                        \   15-17   . . . .  . 1 . .  . . . . 
                        \   18-1A   . . . .  . 2 . .  . . . . 
                        \   1B-1D   . . . .  . 1 . .  . . . . 
                        \   1E-20   . . . .  . 2 . .  . . . . 
                        \
                        \ The numbers down the left side correspond to the byte
                        \ numbers within the sprite definition (sprites have
                        \ three bytes for each pixel line)
                        \
                        \ We will set sprite 0 below to be a multicolour sprite,
                        \ so this pattern equates to a sprite definition like
                        \ this:
                        \
                        \   00-02   00000000 00100000 00000000
                        \   03-05   00000000 00010000 00000000
                        \   06-08   00000000 00100000 00000000
                        \   09-0B   00000000 00010000 00000000
                        \   0C-0E   00000000 00100000 00000000
                        \   0F-11   10011001 10011001 10011000
                        \   12-14   00000000 00100000 00000000
                        \   15-17   00000000 00010000 00000000
                        \   18-1A   00000000 00100000 00000000
                        \   1B-1D   00000000 00010000 00000000
                        \   1E-20   00000000 00100000 00000000
                        \
                        \ The sprite definition for sprite 0 lives at SPRITES,
                        \ which has already been filled with zeroes, so now we
                        \ just poke in the non-zero values from above

 LDA #%00100000         \ Set three bytes of the top and bottom crosshairs
 STA SPRITES+&01
 STA SPRITES+&07
 STA SPRITES+&0D
 STA SPRITES+&13
 STA SPRITES+&19
 STA SPRITES+&1F

 LDA #%00010000         \ Set two bytes of the top and bottom crosshairs
 STA SPRITES+&04
 STA SPRITES+&0A
 STA SPRITES+&16
 STA SPRITES+&1C

 LDA #%10011001         \ Set the left arm of the crosshairs
 STA SPRITES+&0F

 LDA #%10011001         \ Set the centre of the crosshairs
 STA SPRITES+&10

 LDA #%10011000         \ Set the right arm of the crosshairs
 STA SPRITES+&11

 LDA #%00001110         \ Set bits 1 to 3 of VIC register &10 to set bit 9 of
 STA VIC+&10            \ the x-coordinate for sprites 1 to 3, so when we set
                        \ the coordinates for these sprites below, we add 256

 LDA #%00001111         \ Set VIC register &1C to make sprites 0 to 3
 STA VIC+&1C            \ multicolour

                        \ We now position the following three sprites, which
                        \ together make up the contents of the scanner in the
                        \ top row:
                        \
                        \   * Position sprite 1 at pixel coordinate (264, 51)
                        \
                        \   * Position sprite 2 at pixel coordinate (288, 51)
                        \
                        \   * Position sprite 3 at pixel coordinate (312, 51)

 LDA #8                 \ Set the x-coordinate for sprite 1, which comes to
 STA VIC+&02            \ 256 + 8 = 264

 LDA #32                \ Set the x-coordinate for sprite 2, which comes to
 STA VIC+&04            \ 256 + 32 = 288

 LDA #56                \ Set the x-coordinate for sprite 3, which comes to
 STA VIC+&06            \ 256 + 8 = 312

 LDA #51                \ Set the y-coordinates for sprites 1, 2 and 3 to 51
 STA VIC+&03
 STA VIC+&05
 STA VIC+&07

 LDA #154               \ Set the y-coordinate for sprite 0 to 154
 STA VIC+&01

 LDA #1                 \ Set the colour of sprites 1, 2 and 3 to colour 1
 STA VIC+&28            \ (white)
 STA VIC+&29
 STA VIC+&2A

                        \ We now set the five-byte linear feedback shift
                        \ register to a non-zero value, so we can use it to
                        \ start generating seed numbers

 LDX #4                 \ Set a counter in X for the five seed bytes

 LDA #1                 \ Set A to 1 to use as the value for each seed

.entr2

 STA seedNumberLFSR,X   \ Set the X-th seed number to 1

 DEX                    \ Decrement the seed counter

 BPL entr2              \ Loop back until we have set all five seeds

 LDX #0                 \ We now generate 256 seed numbers to prime the seed
                        \ generator and flush out the first batch of non-random
                        \ numbers

.entr3

 JSR GetNextSeedNumber  \ Set A to the next number from the landscape's sequence
                        \ of seed numbers

 DEX                    \ Decrement the counter in X

 BNE entr3              \ Loop back until we have generated 256 seeds

                        \ We now generate another 256 seed numbers to fill the
                        \ entire page at randomStatic, which we use to produce
                        \ random static in the scanner in the UpdateScannerNow
                        \ routine

.entr4

 JSR GetNextSeedNumber  \ Set A to the next number from the landscape's sequence
                        \ of seed numbers

 STA randomStatic,X     \ Store the seed number in the X-th byte of the page at
                        \ randomStatic

 DEX                    \ Decrement the counter in X

 BNE entr4              \ Loop back until we have randomised the whole page at
                        \ randomStatic

 JMP MainTitleLoop      \ Jump to MainTitleLoop to start the main title loop,
                        \ where we display the title screen, fetch the landscape
                        \ number and code, preview the landscape and then jump
                        \ to the main game loop

