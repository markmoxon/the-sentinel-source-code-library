L4780 = &4780
L4F80 = &4F80
L5780 = &5780
L5F80 = &5F80
L6780 = &6780

L4A50 = &4A50
L4A5C = &4A5C
L4F51 = &4F51
L5049 = &5049


L7C00 = &7C00
L7D90 = &7D90
L7DA0 = &7DA0
L7DB0 = &7DB0
L7E58 = &7E58
L7F20 = &7F20
L7F98 = &7F98
L7FE8 = &7FE8

LCC00 = &CC00

 SCREEN_RAM = &5800
 COLOUR_RAM = &D800

 IRQHandlerSID2 = &FFC2
 IRQHandlerSID1 = &FFC5

\ ******************************************************************************
\
\ THE SENTINEL SOURCE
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
\ This source file contains the main game code for The Sentinel on the Commodore
\ 64.
\
\ ------------------------------------------------------------------------------
\
\ This source file produces the following binary files:
\
\   * gma3.bin
\
\   * gma4.bin
\
\ ******************************************************************************

 INCLUDE "versions/c64/1-source-files/main-sources/the-sentinel-build-options.asm"

 _BBC_VERSION           = (_VERSION = 1)
 _C64_VERSION           = (_VERSION = 2)
 _GMA86                 = (_VARIANT = 1)

\ ******************************************************************************
\
\ Configuration variables
\
\ ******************************************************************************

 CODE% = &0400          \ The address of the main game code

 CODE_1% = &0D00        \ The address where the first block of code will be run

 LOAD_1% = &0D00        \ The address where the first block of code will be
                        \ loaded

 CODE_2% = &8100        \ The address where the second block of code will be run

 LOAD_2% = &8100        \ The address where the second block of code will be
                        \ loaded

 L0 = &0000             \ The 6510 processor port data direction register (see
                        \ page 260 of the Programmer's Reference Guide)

 L1 = &0001             \ The 6510 input/output port register, which we can use
                        \ to configure the Commodore 64 memory layout (see page
                        \ 260 of the Programmer's Reference Guide)

 VIC = &D000            \ Registers for the VIC-II video controller chip, which
                        \ are memory-mapped to the 46 bytes from &D000 to &D02E
                        \ (see page 454 of the Programmer's Reference Guide)

 SID = &D400            \ Registers for the SID sound synthesis chip, which are
                        \ memory-mapped to the 29 bytes from &D400 to &D41C (see
                        \ page 461 of the Programmer's Reference Guide)

 CIA1 = &DC00           \ Registers for the CIA1 I/O interface chip, which
                        \ are memory-mapped to the 16 bytes from &DC00 to &DC0F
                        \ (see page 428 of the Programmer's Reference Guide)

 CIA2 = &DD00           \ Registers for the CIA2 I/O interface chip, which
                        \ are memory-mapped to the 16 bytes from &DD00 to &DD0F
                        \ (see page 428 of the Programmer's Reference Guide)

 KERNALSETMSG = &FF90   \ The Kernal function to control Kernal messages

 KERNALSETLFS = &FFBA   \ The Kernal function to set the logical, first, and
                        \ second addresses for file access

 KERNALSETNAM = &FFBD   \ The Kernal function to set a filename

 KERNALOPEN = &FFC0     \ The Kernal function to open a logical file

 KERNALCHKOUT = &FFC9   \ The Kernal function to open a file

 KERNALCLRCHN = &FFCC   \ The Kernal function to clear I/O channels

 KERNALCHROUT = &FFD2   \ The Kernal function to print characters

 KERNALGETIN = &FFE4    \ The Kernal function to read a byte from the default
                        \ input

 KERNALCLALL = &FFE7    \ The Kernal function to clear the file table

 KERNALLOAD = &FFD5     \ The Kernal function to load a file from a device

 OSRDCH = &FFE0         \ The address for the BBC Micro's OSRDCH routine

 OSWRCH = &FFEE         \ The address for the BBC Micro's OSWRCH routine

 OSBYTE = &FFF4         \ The address for the BBC Micro's OSBYTE routine

 OSWORD = &FFF1         \ The address for the BBC Micro's OSWORD routine

INCLUDE "library/common/main/workspace/zero_page.asm"
INCLUDE "library/common/main/workspace/stack_variables.asm"

\ ******************************************************************************
\
\ THE SENTINEL MAIN GAME CODE
\
\ Produces the binary files gma3.unprot.bin and gma4.bin that contain the main
\ game code.
\
\ ******************************************************************************

 ORG CODE%              \ Set the assembly address to &0400

INCLUDE "library/common/main/variable/tiledata.asm"
INCLUDE "library/common/main/workspace/mos_sound_and_printer_buffers.asm"
INCLUDE "library/common/main/variable/xobject.asm"
INCLUDE "library/common/main/variable/yobjecthi.asm"
INCLUDE "library/common/main/variable/zobject.asm"
INCLUDE "library/common/main/variable/objectyawangle.asm"
INCLUDE "library/common/main/variable/yobjectlo.asm"
INCLUDE "library/common/main/variable/objecttypes.asm"
INCLUDE "library/common/main/variable/drawviewpitchlo.asm"
INCLUDE "library/common/main/variable/drawviewpitchhi.asm"
INCLUDE "library/common/main/variable/xpolygonpointhi.asm"
INCLUDE "library/common/main/variable/drawviewyawlo.asm"
INCLUDE "library/common/main/workspace/main_variable_workspace.asm"
INCLUDE "library/c64/main/workspace/screen_buffers.asm"

\ ******************************************************************************
\
\ THE SENTINEL SOURCE CODE BLOCK 1
\
\ Produces the binary file gma3.unprot.bin that gets encrypted into gma3.bin by
\ the-sentinel-checksum.py.
\
\ ******************************************************************************

 CLEAR CODE_1% - 2, P%  \ Clear two bytes for the PRG header

 ORG CODE_1% - 2        \ Add a two-byte PRG header to the start of the file
 EQUW LOAD_1%           \ that contains the load address

INCLUDE "library/common/main/subroutine/nmihandler.asm"
INCLUDE "library/common/main/variable/irq1address.asm"
INCLUDE "library/common/main/subroutine/multiply8x8.asm"
INCLUDE "library/common/main/subroutine/getanglefromcoords_part_1_of_3.asm"
INCLUDE "library/common/main/subroutine/getanglefromcoords_part_2_of_3.asm"
INCLUDE "library/common/main/subroutine/getanglefromcoords_part_3_of_3.asm"
INCLUDE "library/common/main/subroutine/getrotationmatrix_part_1_of_5.asm"
INCLUDE "library/common/main/subroutine/getrotationmatrix_part_2_of_5.asm"
INCLUDE "library/common/main/subroutine/getrotationmatrix_part_3_of_5.asm"
INCLUDE "library/common/main/subroutine/getrotationmatrix_part_4_of_5.asm"
INCLUDE "library/common/main/subroutine/getrotationmatrix_part_5_of_5.asm"
INCLUDE "library/common/main/variable/xstorematrix.asm"
INCLUDE "library/common/main/subroutine/crackerseed.asm"
INCLUDE "library/common/main/subroutine/getangleinradians.asm"
INCLUDE "library/common/main/subroutine/multiply8x16.asm"
INCLUDE "library/common/main/subroutine/scankeyboard.asm"
INCLUDE "library/common/main/subroutine/getsineandcosine.asm"
INCLUDE "library/common/main/subroutine/multiply16x16.asm"
INCLUDE "library/common/main/subroutine/absolute16bit.asm"
INCLUDE "library/common/main/subroutine/negate16bit.asm"
INCLUDE "library/common/main/subroutine/maintitleloop.asm"
INCLUDE "library/common/main/subroutine/secretcodeerror.asm"
INCLUDE "library/common/main/variable/secretcode0000.asm"
INCLUDE "library/common/main/subroutine/clearscreen.asm"
INCLUDE "library/common/main/subroutine/panlandscapeview.asm"
INCLUDE "library/common/main/variable/highestpitchangle.asm"
INCLUDE "library/common/main/variable/lowestpitchangle.asm"
INCLUDE "library/common/main/subroutine/resetvariables.asm"
INCLUDE "library/common/main/subroutine/resettilesobjects.asm"
INCLUDE "library/common/main/subroutine/checkforkeypresses.asm"
INCLUDE "library/common/main/subroutine/focusonkeyaction.asm"
INCLUDE "library/common/main/subroutine/checkforsamepankey.asm"
INCLUDE "library/common/main/variable/spacekeydebounce.asm"

 EQUB &00               \ This byte appears to be unused

INCLUDE "library/common/main/subroutine/spawnobjectbelow.asm"
INCLUDE "library/common/main/subroutine/getnextseed0to30.asm"
INCLUDE "library/common/main/subroutine/processgameplay.asm"

\ ******************************************************************************
\
\       Name: L130B
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L130B

 EQUB 0

INCLUDE "library/common/main/subroutine/updateenemytimers.asm"

\ ******************************************************************************
\
\       Name: timerAdjust
\       Type: Variable
\   Category: Gameplay
\    Summary: ???
\
\ ******************************************************************************

.timerAdjust

 EQUB 0

INCLUDE "library/common/main/subroutine/resetscreenaddress.asm"
INCLUDE "library/common/main/subroutine/initialisesights.asm"
INCLUDE "library/common/main/subroutine/scanforgamekeys.asm"
INCLUDE "library/common/main/variable/gamekeys.asm"
INCLUDE "library/common/main/variable/keyloggerconfig.asm"
INCLUDE "library/common/main/subroutine/drawtitleview.asm"
INCLUDE "library/common/main/variable/ytextviewer.asm"
INCLUDE "library/common/main/variable/textviewerpitch.asm"
INCLUDE "library/common/main/variable/xtextviewer.asm"
INCLUDE "library/common/main/variable/titleoffset.asm"
INCLUDE "library/common/main/variable/ztextviewer.asm"
INCLUDE "library/common/main/variable/textvieweryaw.asm"
INCLUDE "library/common/main/variable/viewtype.asm"
INCLUDE "library/common/main/subroutine/spawnenemies.asm"
INCLUDE "library/common/main/subroutine/spawnplayer.asm"
INCLUDE "library/common/main/subroutine/spawntrees.asm"
INCLUDE "library/common/main/subroutine/checksecretcode_part_1_of_2.asm"
INCLUDE "library/common/main/variable/landscapecolour3.asm"
INCLUDE "library/common/main/subroutine/checksecretcode_part_2_of_2.asm"
INCLUDE "library/common/main/variable/landscapecolour2.asm"
INCLUDE "library/common/main/subroutine/addenemiestotiles.asm"
INCLUDE "library/common/main/subroutine/gettilesataltitude.asm"
INCLUDE "library/common/main/variable/leadingbitmask.asm"
INCLUDE "library/common/main/subroutine/gethighesttiles.asm"
INCLUDE "library/common/main/subroutine/updatescanner.asm"
INCLUDE "library/common/main/subroutine/updatescannernow.asm"
INCLUDE "library/common/main/variable/scannerstatic.asm"
INCLUDE "library/common/main/variable/scannerblock.asm"
INCLUDE "library/common/main/variable/scannerstate.asm"
INCLUDE "library/common/main/variable/scannerpixelbyte.asm"

\ ******************************************************************************
\
\       Name: L16AD
\       Type: Variable
\   Category: Scanner/energy row
\    Summary: ???
\
\ ******************************************************************************

.L16AD

 EQUB &C1, &C0, &82, &81, &80, &42, &41, &40

INCLUDE "library/common/main/subroutine/applyenemytactics.asm"
INCLUDE "library/common/main/subroutine/moveontonextenemy.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_1_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_2_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_3_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_4_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_5_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_6_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_7_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_8_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_9_of_10.asm"
INCLUDE "library/common/main/subroutine/applytactics_part_10_of_10.asm"
INCLUDE "library/common/main/subroutine/checkenemygaze_part_1_of_2.asm"
INCLUDE "library/common/main/subroutine/altercrackerseed.asm"
INCLUDE "library/common/main/subroutine/checkenemygaze_part_2_of_2.asm"
INCLUDE "library/common/main/variable/xstoreenemygaze.asm"
INCLUDE "library/common/main/subroutine/getplayerdrain.asm"

\ ******************************************************************************
\
\       Name: L1972
\       Type: Variable
\   Category: Gameplay
\    Summary: ???
\
\ ******************************************************************************

.L1972

 EQUB 0

INCLUDE "library/common/main/subroutine/resetmeaniescan.asm"
INCLUDE "library/common/main/subroutine/scanformeanietree.asm"
INCLUDE "library/common/main/subroutine/drainobjectenergy.asm"
INCLUDE "library/common/main/subroutine/expendenemyenergy.asm"
INCLUDE "library/common/main/subroutine/getnextlandscape.asm"
INCLUDE "library/common/main/subroutine/findobjecttodrain.asm"
INCLUDE "library/common/main/subroutine/abortwhenvisible.asm"
INCLUDE "library/common/main/subroutine/finishenemytactics.asm"
INCLUDE "library/common/main/subroutine/checkobjvisibility.asm"
INCLUDE "library/common/main/subroutine/processactionkeys_part_1_of_2.asm"
INCLUDE "library/common/main/subroutine/setplayerisontower.asm"
INCLUDE "library/common/main/subroutine/processactionkeys_part_2_of_2.asm"
INCLUDE "library/common/main/subroutine/getsightsvector.asm"
INCLUDE "library/common/main/subroutine/getvectorforangles.asm"
INCLUDE "library/common/main/subroutine/multiplycoords.asm"
INCLUDE "library/common/main/subroutine/divideby16.asm"
INCLUDE "library/common/main/subroutine/addvectortocoord.asm"

 EQUB &00               \ This byte appears to be unused

INCLUDE "library/common/main/subroutine/followgazevector_part_1_of_5.asm"
INCLUDE "library/common/main/subroutine/followgazevector_part_2_of_5.asm"
INCLUDE "library/common/main/subroutine/followgazevector_part_3_of_5.asm"
INCLUDE "library/common/main/subroutine/followgazevector_part_4_of_5.asm"
INCLUDE "library/common/main/subroutine/followgazevector_part_5_of_5.asm"
INCLUDE "library/common/main/variable/tileedges.asm"
INCLUDE "library/common/main/subroutine/gettilealtitude.asm"
INCLUDE "library/common/main/subroutine/checkfortilecentre.asm"
INCLUDE "library/common/main/subroutine/getobjectcoords.asm"
INCLUDE "library/common/main/subroutine/deleteobject.asm"
INCLUDE "library/common/main/subroutine/spawnobjectontile.asm"
INCLUDE "library/common/main/variable/tilenumber.asm"
INCLUDE "library/common/main/subroutine/drawupdatedobject.asm"
INCLUDE "library/common/main/variable/screenbufferaddr.asm"
INCLUDE "library/common/main/variable/objscreenaddr.asm"
INCLUDE "library/common/main/variable/ditherouterloop.asm"
INCLUDE "library/common/main/variable/yawadjustmenthi.asm"
INCLUDE "library/common/main/subroutine/getobjvisibility.asm"
INCLUDE "library/common/main/variable/objecthalfwidth.asm"

\ ******************************************************************************
\
\       Name: L2119
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: ???
\
\ ******************************************************************************

.L2119

 EQUB 0

\ ******************************************************************************
\
\       Name: L211A
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: ???
\
\ ******************************************************************************

.L211A

 EQUB 0

\ ******************************************************************************
\
\       Name: L211B
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: ???
\
\ ******************************************************************************

.L211B

 EQUB 0

\ ******************************************************************************
\
\       Name: L211C
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: ???
\
\ ******************************************************************************

.L211C

 EQUB 0

INCLUDE "library/common/main/subroutine/getobjectnumber.asm"
INCLUDE "library/common/main/subroutine/updateplayerenergy.asm"
INCLUDE "library/common/main/variable/objecttypeenergy.asm"
INCLUDE "library/common/main/subroutine/performhyperspace.asm"
INCLUDE "library/common/main/subroutine/drawobjectstack.asm"
INCLUDE "library/common/main/subroutine/fillscreen.asm"
INCLUDE "library/common/main/variable/backgroundeven.asm"
INCLUDE "library/common/main/variable/backgroundodd.asm"
INCLUDE "library/common/main/variable/pixelbitmask.asm"
INCLUDE "library/common/main/variable/colourpixels.asm"
INCLUDE "library/common/main/variable/pixelstoleft.asm"
INCLUDE "library/common/main/variable/pixelstoright.asm"
INCLUDE "library/common/main/variable/leftpixels.asm"
INCLUDE "library/common/main/variable/buffersoffsetlo.asm"
INCLUDE "library/common/main/variable/buffersoffsethi.asm"
INCLUDE "library/common/main/subroutine/drawpolygonlines_part_1_of_4.asm"
INCLUDE "library/common/main/subroutine/drawpolygonlines_part_2_of_4.asm"
INCLUDE "library/common/main/subroutine/drawpolygonlines_part_3_of_4.asm"
INCLUDE "library/common/main/subroutine/drawpolygonlines_part_4_of_4.asm"
INCLUDE "library/common/main/subroutine/gettilevisibility.asm"
INCLUDE "library/common/main/variable/visibilebitmask.asm"
INCLUDE "library/common/main/subroutine/getrowvisibility_part_1_of_2.asm"
INCLUDE "library/common/main/subroutine/checksecretstash.asm"
INCLUDE "library/common/main/subroutine/getrowvisibility_part_2_of_2.asm"
INCLUDE "library/common/main/subroutine/gettilealtitudes.asm"
INCLUDE "library/common/main/subroutine/drawlandscapeview_part_1_of_3.asm"
INCLUDE "library/common/main/subroutine/drawlandscapeview_part_2_of_3.asm"
INCLUDE "library/common/main/subroutine/drawlandscapeview_part_3_of_3.asm"
INCLUDE "library/common/main/variable/quadrantoffsets.asm"
INCLUDE "library/common/main/subroutine/gettileviewedges.asm"
INCLUDE "library/common/main/subroutine/gettileedgetoleft.asm"
INCLUDE "library/common/main/subroutine/gettileedgetoright.asm"
INCLUDE "library/common/main/subroutine/gettileviewangles_part_1_of_4.asm"
INCLUDE "library/common/main/subroutine/gettileviewangles_part_2_of_4.asm"
INCLUDE "library/common/main/subroutine/gettileviewangles_part_3_of_4.asm"
INCLUDE "library/common/main/subroutine/gettileviewangles_part_4_of_4.asm"
INCLUDE "library/common/main/subroutine/drawlandscaperow.asm"
INCLUDE "library/common/main/subroutine/flipbuffertype.asm"
INCLUDE "library/common/main/subroutine/configurebuffer.asm"
INCLUDE "library/common/main/variable/buffersorigin.asm"
INCLUDE "library/common/main/variable/xbuffersleft.asm"
INCLUDE "library/common/main/variable/xbufferswidth.asm"
INCLUDE "library/common/main/variable/buffersminyaw.asm"
INCLUDE "library/common/main/subroutine/configureobjbuffer.asm"
INCLUDE "library/common/main/subroutine/drawtileandobjects.asm"
INCLUDE "library/common/main/subroutine/drawflattile.asm"
INCLUDE "library/common/main/subroutine/setsecretstash.asm"
INCLUDE "library/common/main/subroutine/drawonefacetile.asm"
INCLUDE "library/common/main/subroutine/drawslopingtile.asm"
INCLUDE "library/common/main/subroutine/drawtwofacetile.asm"
INCLUDE "library/common/main/subroutine/drawpolygon.asm"
INCLUDE "library/common/main/subroutine/generatelandscape.asm"
INCLUDE "library/common/main/subroutine/processtiledata.asm"
INCLUDE "library/common/main/subroutine/smoothtiledata.asm"
INCLUDE "library/common/main/subroutine/gettiledata.asm"
INCLUDE "library/common/main/subroutine/smoothtilecorners_part_1_of_4.asm"
INCLUDE "library/common/main/subroutine/smoothtilecorners_part_2_of_4.asm"
INCLUDE "library/common/main/subroutine/smoothtilecorners_part_3_of_4.asm"
INCLUDE "library/common/main/subroutine/setcrackerseed.asm"
INCLUDE "library/common/main/subroutine/smoothtilecorners_part_4_of_4.asm"
INCLUDE "library/common/main/subroutine/gettileshape.asm"
INCLUDE "library/common/main/variable/trianglepointadd.asm"
INCLUDE "library/common/main/variable/tileshapecolour.asm"
INCLUDE "library/common/main/variable/trianglestart.asm"
INCLUDE "library/common/main/subroutine/getpolygonlines_part_1_of_6.asm"
INCLUDE "library/common/main/subroutine/getpolygonlines_part_2_of_6.asm"
INCLUDE "library/common/main/subroutine/getpolygonlines_part_3_of_6.asm"
INCLUDE "library/common/main/subroutine/getpolygonlines_part_4_of_6.asm"
INCLUDE "library/common/main/subroutine/getpolygonlines_part_5_of_6.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_1_of_8.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_2_of_8.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_3_of_8.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_4_of_8.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_5_of_8.asm"
INCLUDE "library/common/main/subroutine/getpolygonlines_part_6_of_6.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_6_of_8.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_7_of_8.asm"
INCLUDE "library/common/main/subroutine/tracepolygonedge_part_8_of_8.asm"
INCLUDE "library/common/main/subroutine/corruptsecretcode.asm"
INCLUDE "library/common/main/subroutine/modifystoringcode.asm"
INCLUDE "library/common/main/subroutine/getnextseednumber.asm"
INCLUDE "library/common/main/variable/ystorenextseed.asm"
INCLUDE "library/common/main/subroutine/printnumber.asm"
INCLUDE "library/common/main/subroutine/printdigit.asm"
INCLUDE "library/common/main/subroutine/spawncharacter3d_part_1_of_2.asm"
INCLUDE "library/common/main/subroutine/checkcrackerseed.asm"
INCLUDE "library/common/main/subroutine/spawncharacter3d_part_2_of_2.asm"
INCLUDE "library/common/main/variable/objblocknumber.asm"
INCLUDE "library/common/main/subroutine/drawtitlescreen.asm"
INCLUDE "library/common/main/variable/screentype.asm"
INCLUDE "library/common/main/variable/titletext.asm"
INCLUDE "library/common/main/subroutine/readnumber.asm"
INCLUDE "library/common/main/subroutine/printinputbuffer.asm"
INCLUDE "library/common/main/subroutine/stringtonumber.asm"
INCLUDE "library/common/main/subroutine/digittonumber.asm"
INCLUDE "library/common/main/subroutine/print2digitbcd.asm"
INCLUDE "library/common/main/subroutine/getnextseedasbcd.asm"
INCLUDE "library/common/main/variable/lownibblebcd.asm"
INCLUDE "library/common/main/subroutine/spawnsecretcode3d.asm"
INCLUDE "library/common/main/subroutine/printlandscapenum.asm"
INCLUDE "library/common/main/subroutine/initialiseseeds.asm"
INCLUDE "library/common/main/subroutine/processcharacter.asm"
INCLUDE "library/common/main/subroutine/getenemycount.asm"
INCLUDE "library/common/main/subroutine/getnextseed0to22.asm"
INCLUDE "library/common/main/subroutine/getplayerenergybcd.asm"
INCLUDE "library/common/main/subroutine/makesound.asm"
INCLUDE "library/common/main/subroutine/processvolumekeys.asm"
INCLUDE "library/common/main/variable/volumelevel.asm"
INCLUDE "library/common/main/subroutine/processpausekeys.asm"
INCLUDE "library/common/main/subroutine/processmusic.asm"
INCLUDE "library/common/main/subroutine/flushsoundbuffers.asm"
INCLUDE "library/common/main/subroutine/flushsoundbuffer0.asm"
INCLUDE "library/common/main/subroutine/flushbuffer.asm"
INCLUDE "library/common/main/subroutine/processsound.asm"
INCLUDE "library/common/main/subroutine/playgame.asm"
INCLUDE "library/common/main/subroutine/maingameloop_part_1_of_2.asm"
INCLUDE "library/common/main/subroutine/finishlandscape.asm"
INCLUDE "library/common/main/subroutine/maingameloop_part_2_of_2.asm"

 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ These bytes appear to be
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ unused
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ These values are workspace
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ noise and have no meaning
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &BF, &00
 EQUB &00

\ ******************************************************************************
\
\       Name: sub_C3700
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C3700

 LDX viewingObject                              ; 3700: A6 6E       .n
 LDA xObject,X                            ; 3702: BD 00 09    ...
 STA xTileViewer                              ; 3705: 85 03       ..
 LDA zObject,X                            ; 3707: BD 80 09    ...
 STA zTileViewer                              ; 370A: 85 1D       ..
 LDA #&1F                               ; 370C: A9 1F       ..
 STA zTile                              ; 370E: 85 26       .&

.C3710

 LDA #&1F                               ; 3710: A9 1F       ..
 STA xTile                              ; 3712: 85 24       .$
 JSR ProcessSound                          ; 3714: 20 2C 35     ,5

.C3717

 LDA #&80                               ; 3717: A9 80       ..
 STA xDeltaLo                              ; 3719: 85 80       ..
 STA zDeltaLo                              ; 371B: 85 82       ..
 CLC                                    ; 371D: 18          .
 LDA xTile                              ; 371E: A5 24       .$
 SBC xTileViewer                              ; 3720: E5 03       ..
 STA xVectorHi                              ; 3722: 85 86       ..
 BPL C3731                              ; 3724: 10 0B       ..
 LDA #0                                 ; 3726: A9 00       ..
 SEC                                    ; 3728: 38          8
 SBC xDeltaLo                              ; 3729: E5 80       ..
 STA xDeltaLo                              ; 372B: 85 80       ..
 LDA #0                                 ; 372D: A9 00       ..
 SBC xVectorHi                              ; 372F: E5 86       ..

.C3731

 STA xDeltaAbsoluteHi                              ; 3731: 85 83       ..
 CLC                                    ; 3733: 18          .
 LDA zTile                              ; 3734: A5 26       .&
 SBC zTileViewer                              ; 3736: E5 1D       ..
 STA zDeltaHi                              ; 3738: 85 88       ..
 BPL C3747                              ; 373A: 10 0B       ..
 LDA #0                                 ; 373C: A9 00       ..
 SEC                                    ; 373E: 38          8
 SBC zDeltaLo                              ; 373F: E5 82       ..
 STA zDeltaLo                              ; 3741: 85 82       ..
 LDA #0                                 ; 3743: A9 00       ..
 SBC zDeltaHi                              ; 3745: E5 88       ..

.C3747

 STA zDeltaAbsoluteHi                              ; 3747: 85 85       ..
 JSR GetHypotenuseAngle                          ; 3749: 20 87 92     ..
 LDA xTile                              ; 374C: A5 24       .$
 ASL A                                  ; 374E: 0A          .
 ASL A                                  ; 374F: 0A          .
 ASL A                                  ; 3750: 0A          .
 AND #&E0                               ; 3751: 29 E0       ).
 ORA zTile                              ; 3753: 05 26       .&
 STA drawingTableIndex                              ; 3755: 85 21       .!
 TAY                                    ; 3757: A8          .
 LDA xTile                              ; 3758: A5 24       .$
 AND #3                                 ; 375A: 29 03       ).
 CLC                                    ; 375C: 18          .
 ADC #4                                 ; 375D: 69 04       i.
 STA tileDataPage+1                              ; 375F: 85 5F       ._
 ADC #&B8                               ; 3761: 69 B8       i.
 STA L00A9                              ; 3763: 85 A9       ..
 ADC #4                                 ; 3765: 69 04       i.
 STA L00AB                              ; 3767: 85 AB       ..
 ADC #4                                 ; 3769: 69 04       i.
 STA L00AD                              ; 376B: 85 AD       ..
 ADC #4                                 ; 376D: 69 04       i.
 STA L00AF                              ; 376F: 85 AF       ..
 LDA angleLo                              ; 3771: A5 8A       ..
 STA (L00A8),Y                          ; 3773: 91 A8       ..
 LDA angleHi                              ; 3775: A5 8B       ..
 STA (L00AA),Y                          ; 3777: 91 AA       ..
 JSR GetHypotenuse                          ; 3779: 20 7F 93     ..
 LDA (tileDataPage),Y                          ; 377C: B1 5E       .^
 CMP #&C0                               ; 377E: C9 C0       ..
 BCC C3792                              ; 3780: 90 10       ..

.loop_C3782

 AND #&3F ; '?'                         ; 3782: 29 3F       )?
 TAY                                    ; 3784: A8          .
 LDA objectFlags,Y                            ; 3785: B9 00 01    ...
 CMP #&40 ; '@'                         ; 3788: C9 40       .@
 BCS loop_C3782                         ; 378A: B0 F6       ..
 LDA yObjectHi,Y                            ; 378C: B9 40 09    .@.
 JMP C3796                              ; 378F: 4C 96 37    L.7

.C3792

 LSR A                                  ; 3792: 4A          J
 LSR A                                  ; 3793: 4A          J
 LSR A                                  ; 3794: 4A          J
 LSR A                                  ; 3795: 4A          J

.C3796

 STA U                              ; 3796: 85 75       .u
 LDX viewingObject                              ; 3798: A6 6E       .n
 LDA #0                                 ; 379A: A9 00       ..
 SEC                                    ; 379C: 38          8
 SBC yObjectLo,X                            ; 379D: FD 00 0A    ...
 STA xDeltaLo                              ; 37A0: 85 80       ..
 LDA U                              ; 37A2: A5 75       .u
 SBC yObjectHi,X                            ; 37A4: FD 40 09    .@.
 STA xVectorHi                              ; 37A7: 85 86       ..
 BPL C37B6                              ; 37A9: 10 0B       ..
 LDA #0                                 ; 37AB: A9 00       ..
 SEC                                    ; 37AD: 38          8
 SBC xDeltaLo                              ; 37AE: E5 80       ..
 STA xDeltaLo                              ; 37B0: 85 80       ..
 LDA #0                                 ; 37B2: A9 00       ..
 SBC xVectorHi                              ; 37B4: E5 86       ..

.C37B6

 STA xDeltaAbsoluteHi                              ; 37B6: 85 83       ..
 LDA hypotenuseLo                              ; 37B8: A5 7C       .|
 STA zDeltaLo                              ; 37BA: 85 82       ..
 LDA hypotenuseHi                              ; 37BC: A5 7D       .}
 STA zDeltaAbsoluteHi                              ; 37BE: 85 85       ..
 LDA #0                                 ; 37C0: A9 00       ..
 STA zDeltaHi                              ; 37C2: 85 88       ..
 JSR GetHypotenuseAngle                          ; 37C4: 20 87 92     ..
 LDY drawingTableIndex                              ; 37C7: A4 21       .!
 LDA angleHi                              ; 37C9: A5 8B       ..
 PHP                                    ; 37CB: 08          .
 LSR A                                  ; 37CC: 4A          J
 ROR angleLo                              ; 37CD: 66 8A       f.
 LSR A                                  ; 37CF: 4A          J
 ROR angleLo                              ; 37D0: 66 8A       f.
 LSR A                                  ; 37D2: 4A          J
 ROR angleLo                              ; 37D3: 66 8A       f.
 LSR A                                  ; 37D5: 4A          J
 ROR angleLo                              ; 37D6: 66 8A       f.
 PLP                                    ; 37D8: 28          (
 BPL C37DD                              ; 37D9: 10 02       ..
 ORA #&F0                               ; 37DB: 09 F0       ..

.C37DD

 STA (L00AE),Y                          ; 37DD: 91 AE       ..
 LDA angleLo                              ; 37DF: A5 8A       ..
 STA (L00AC),Y                          ; 37E1: 91 AC       ..
 DEC xTile                              ; 37E3: C6 24       .$
 BMI C37EA                              ; 37E5: 30 03       0.
 JMP C3717                              ; 37E7: 4C 17 37    L.7

.C37EA

 DEC zTile                              ; 37EA: C6 26       .&
 BMI return_35                          ; 37EC: 30 03       0.
 JMP C3710                              ; 37EE: 4C 10 37    L.7

.return_35

 RTS                                    ; 37F1: 60          `

\ ******************************************************************************
\
\       Name: sub_C37F2
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C37F2

 STY xTile                              ; 37F2: 84 24       .$
 STY playerTileObscured                              ; 37F4: 84 0F       ..
 TYA                                    ; 37F6: 98          .
 ORA drawingTableOffset                              ; 37F7: 05 05       ..
 STA drawingTableIndex                              ; 37F9: 85 21       .!
 BIT viewingArcRightYaw                              ; 37FB: 24 1C       $.
 BMI C3813                              ; 37FD: 30 14       0.
 BVS C3808                              ; 37FF: 70 07       p.
 LDA xTile                              ; 3801: A5 24       .$
 LDY zTile                              ; 3803: A4 26       .&
 JMP C382A                              ; 3805: 4C 2A 38    L*8

.C3808

 LDA #&1F                               ; 3808: A9 1F       ..
 SEC                                    ; 380A: 38          8
 SBC xTile                              ; 380B: E5 24       .$
 TAY                                    ; 380D: A8          .
 LDA zTile                              ; 380E: A5 26       .&
 JMP C382A                              ; 3810: 4C 2A 38    L*8

.C3813

 BVS C3823                              ; 3813: 70 0E       p.
 LDA #&1F                               ; 3815: A9 1F       ..
 SEC                                    ; 3817: 38          8
 SBC zTile                              ; 3818: E5 26       .&
 TAY                                    ; 381A: A8          .
 LDA #&1F                               ; 381B: A9 1F       ..
 SEC                                    ; 381D: 38          8
 SBC xTile                              ; 381E: E5 24       .$
 JMP C382A                              ; 3820: 4C 2A 38    L*8

.C3823

 LDA #&1F                               ; 3823: A9 1F       ..
 SEC                                    ; 3825: 38          8
 SBC zTile                              ; 3826: E5 26       .&
 LDY xTile                              ; 3828: A4 24       .$

.C382A

 STY T                              ; 382A: 84 74       .t
 TAX                                    ; 382C: AA          .
 ASL A                                  ; 382D: 0A          .
 ASL A                                  ; 382E: 0A          .
 ASL A                                  ; 382F: 0A          .
 AND #&E0                               ; 3830: 29 E0       ).
 ORA T                              ; 3832: 05 74       .t
 TAY                                    ; 3834: A8          .
 TXA                                    ; 3835: 8A          .
 AND #3                                 ; 3836: 29 03       ).
 STA T                              ; 3838: 85 74       .t
 CLC                                    ; 383A: 18          .
 ADC #4                                 ; 383B: 69 04       i.
 STA tileDataPage+1                              ; 383D: 85 5F       ._
 ADC #&B8                               ; 383F: 69 B8       i.
 STA L00A9                              ; 3841: 85 A9       ..
 ADC #4                                 ; 3843: 69 04       i.
 STA L00AB                              ; 3845: 85 AB       ..
 ADC #4                                 ; 3847: 69 04       i.
 STA L00AD                              ; 3849: 85 AD       ..
 ADC #4                                 ; 384B: 69 04       i.
 STA L00AF                              ; 384D: 85 AF       ..
 LDX drawingTableIndex                              ; 384F: A6 21       .!
 LDA (L00A8),Y                          ; 3851: B1 A8       ..
 SEC                                    ; 3853: 38          8
 SBC yawAdjustmentLo                              ; 3854: E5 1F       ..
 STA drawViewYawLo,X                            ; 3856: 9D A0 0B    ...
 LDA (L00AA),Y                          ; 3859: B1 AA       ..
 SBC L00B2                              ; 385B: E5 B2       ..
 STA drawViewYawHi,X                            ; 385D: 9D 00 A8    ...
 LDA (L00AC),Y                          ; 3860: B1 AC       ..
 SEC                                    ; 3862: 38          8
 SBC L00B0                              ; 3863: E5 B0       ..
 STA drawViewPitchLo,X                            ; 3865: 9D 80 0A    ...
 LDA (L00AE),Y                          ; 3868: B1 AE       ..
 SBC L00B1                              ; 386A: E5 B1       ..
 STA drawViewPitchHi,X                            ; 386C: 9D E0 0A    ...
 LDA (tileDataPage),Y                          ; 386F: B1 5E       .^
 STA oddVisibility,X                            ; 3871: 9D 80 01    ...
 CMP #&C0                               ; 3874: C9 C0       ..
 BCS C388A                              ; 3876: B0 12       ..
 TYA                                    ; 3878: 98          .
 LSR A                                  ; 3879: 4A          J
 TAY                                    ; 387A: A8          .
 ROL T                              ; 387B: 26 74       &t
 LDA tileVisibility,Y                            ; 387D: B9 80 3E    ..>
 LDY T                              ; 3880: A4 74       .t
 AND visibileBitMask,Y                            ; 3882: 39 DA 24    9.$
 BNE C388A                              ; 3885: D0 03       ..
 STA oddVisibility,X                            ; 3887: 9D 80 01    ...

.C388A

 LDA #0                                 ; 388A: A9 00       ..
 LDY drawViewYawHi,X                            ; 388C: BC 00 A8    ...
 CPY bufferMinYawHi                              ; 388F: C4 07       ..
 BCC C38A6                              ; 3891: 90 13       ..
 BNE C389F                              ; 3893: D0 0A       ..
 LDY drawViewYawLo,X                            ; 3895: BC A0 0B    ...
 CPY bufferMinYawLo                              ; 3898: C4 28       .(
 BCC C38A6                              ; 389A: 90 0A       ..
 LDY drawViewYawHi,X                            ; 389C: BC 00 A8    ...

.C389F

 ROR A                                  ; 389F: 6A          j
 CPY bufferMaxYawHi                              ; 38A0: C4 12       ..
 BCC C38A6                              ; 38A2: 90 02       ..
 ADC #0                                 ; 38A4: 69 00       i.

.C38A6

 LDY playerTileObscured                              ; 38A6: A4 0F       ..
 STA tileIsOnScreen                              ; 38A8: 85 7F       ..
 TAX                                    ; 38AA: AA          .
 CLC                                    ; 38AB: 18          .
 RTS                                    ; 38AC: 60          `

\ ******************************************************************************
\
\       Name: sub_C38AD
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C38AD

 STA screenBufferRow0,X
 STA screenBufferRow0+80,X
 STA screenBufferRow0+160,X
 STA screenBufferRow0+240,X

 STA screenBufferRow1,X
 STA screenBufferRow1+80,X
 STA screenBufferRow1+160,X
 STA screenBufferRow1+240,X

 STA screenBufferRow2,X
 STA screenBufferRow2+80,X
 STA screenBufferRow2+160,X
 STA screenBufferRow2+240,X

 STA screenBufferRow3,X
 STA screenBufferRow3+80,X
 STA screenBufferRow3+160,X
 STA screenBufferRow3+240,X

 STA screenBufferRow4,X
 STA screenBufferRow4+80,X
 STA screenBufferRow4+160,X
 STA screenBufferRow4+240,X

 STA screenBufferRow5,X
 STA screenBufferRow5+80,X
 STA screenBufferRow5+160,X
 STA screenBufferRow5+240,X

 STA screenBufferRow6,X
 STA screenBufferRow6+80,X
 STA screenBufferRow6+160,X
 STA screenBufferRow6+240,X

 STA screenBufferRow7,X
 STA screenBufferRow7+80,X
 STA screenBufferRow7+160,X
 STA screenBufferRow7+240,X

 DEX
 DEX

 BPL sub_C38AD

 RTS

\ ******************************************************************************
\
\       Name: sub_C3912
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C3912

 STA screenBufferRow0,X
 STA screenBufferRow1,X
 STA screenBufferRow2,X
 STA screenBufferRow3,X
 STA screenBufferRow4,X
 STA screenBufferRow5,X
 STA screenBufferRow6,X
 STA screenBufferRow7,X
 STA screenBufferRow8,X
 STA screenBufferRow9,X
 STA screenBufferRow10,X
 STA screenBufferRow11,X
 STA screenBufferRow12,X
 STA screenBufferRow13,X
 STA screenBufferRow14,X
 STA screenBufferRow15,X
 STA screenBufferRow16,X
 STA screenBufferRow17,X
 STA screenBufferRow18,X
 STA screenBufferRow19,X
 STA screenBufferRow20,X
 STA screenBufferRow21,X
 STA screenBufferRow22,X
 STA screenBufferRow23,X

 DEX
 DEX

 BPL sub_C3912

 RTS

 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ These bytes appear to be
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ unused
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ These values are workspace
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ noise and have no meaning
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &40, &FF
 EQUB &FF

\ ******************************************************************************
\
\       Name: L3A00
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L3A00

 EQUB &40, &80, &C0, &00, &40, &00, &40, &80
 EQUB &C0, &00, &40, &00, &40, &80, &C0, &00
 EQUB &40, &00, &40, &80, &C0, &00, &40, &40
 EQUB &00

 EQUB &FF, &FF          \ These bytes appear to be unused
 EQUB &FF, &FF          \
 EQUB &FF, &FF          \ These values are workspace noise and have no meaning
 EQUB &FF

\ ******************************************************************************
\
\       Name: L3A20
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L3A20

 EQUB &41, &42, &43, &45, &46, &48, &49, &4A
 EQUB &4B, &4D, &56, &50, &51, &52, &53, &5D
 EQUB &5E, &58, &59, &5A, &63, &65, &66, &61
 EQUB &40

 EQUB &00, &00          \ These bytes appear to be unused
 EQUB &00, &00
 EQUB &00, &00
 EQUB &00

\ ******************************************************************************
\
\       Name: L3A40
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L3A40

 EQUB &00, &00, &00, &00, &08, &00, &00, &00
 EQUB &00, &08, &00, &00, &00, &00, &08, &00
 EQUB &00, &00, &00, &08, &00, &00, &00, &00
 EQUB &20

 EQUB &FF, &FF          \ These bytes appear to be unused
 EQUB &FF, &FF          \
 EQUB &FF, &FF          \ These values are workspace noise and have no meaning
 EQUB &FF

\ ******************************************************************************
\
\       Name: L3A60
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L3A60

 EQUB &00, &28, &50, &78, &A0, &C8, &00, &28
 EQUB &50, &78, &A0, &C8, &00, &28, &50, &78
 EQUB &A0, &C8, &00, &28, &50, &78, &A0, &C8
 EQUB &28

 EQUB &00, &00, &00, &08, &00, &00, &00, &FE    \ These bytes appear to be
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ unused
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ These values are workspace
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &00    \ noise and have no meaning
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &FF
 EQUB &FF, &FF, &FF, &FF, &7E, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &10

INCLUDE "library/common/main/variable/arctanlo.asm"
INCLUDE "library/common/main/variable/arctanhi.asm"
INCLUDE "library/common/main/variable/tanhalfangle.asm"
INCLUDE "library/common/main/variable/screenrowaddrlo.asm"
INCLUDE "library/common/main/variable/bufferrowaddrlo.asm"
INCLUDE "library/common/main/variable/screenrowaddrhi.asm"
INCLUDE "library/common/main/variable/bufferrowaddrhi.asm"
INCLUDE "library/common/main/variable/sightsbyte.asm"
INCLUDE "library/common/main/variable/sightsbyteaddrhi.asm"

 EQUB &08               \ This byte appears to be unused

INCLUDE "library/common/main/variable/edgepixelsleft.asm"
INCLUDE "library/common/main/variable/edgepixelsright.asm"
INCLUDE "library/common/main/variable/tilevisibility.asm"
INCLUDE "library/common/main/variable/secretcodestash.asm"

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

 LDA #HI(IRQHandler)    \ Set the IRQ interrupt service hardware vector at $FFFE
 STA &FFFF              \ to point to the IRQHandler routine, so it gets called
 LDA #LO(IRQHandler)    \ to handle all IRQ interrupts during gameplay
 STA &FFFE

 CLI                    \ Re-enable interrupts

 LDX #0                 \ ???
 LDA #0

.entr1

 STA &7000,X
 DEX
 BNE entr1
 LDA #&C0
 STA &7FF8
 LDA #&C1
 STA &7FF9
 LDA #&C2
 STA &7FFA
 LDA #&C3
 STA &7FFB
 LDA #&20
 STA &7001
 STA &7007
 STA &700D
 STA &7013
 STA &7019
 STA &701F
 LDA #&10
 STA &7004
 STA &700A
 STA &7016
 STA &701C
 LDA #&99
 STA &700F
 LDA #&99
 STA &7010
 LDA #&98
 STA &7011
 LDA #&0E
 STA VIC+&10
 LDA #&0F
 STA VIC+&1C
 LDA #8
 STA VIC+&02
 LDA #&20
 STA VIC+&04
 LDA #&38
 STA VIC+&06
 LDA #&33
 STA VIC+&03
 STA VIC+&05
 STA VIC+&07
 LDA #&9A
 STA VIC+&01
 LDA #1
 STA VIC+&28
 STA VIC+&29
 STA VIC+&2A
 LDX #4
 LDA #1

.entr2

 STA &0C7B,X
 DEX
 BPL entr2
 LDX #0

.entr3

 JSR GetNextSeedNumber
 DEX
 BNE entr3

.entr4

 JSR GetNextSeedNumber
 STA &0200,X
 DEX
 BNE entr4
 JMP MainTitleLoop

 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These bytes appear to be
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ unused
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These values are workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise and have no meaning
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &40, &FF, &FF

\ ******************************************************************************
\
\ Save gma3.unprot.bin
\
\ ******************************************************************************

 SAVE "versions/c64/3-assembled-output/gma3.unprot.bin", CODE_1%-2, P%, LOAD_1%

\ ******************************************************************************
\
\ THE SENTINEL SOURCE CODE BLOCK 2
\
\ Produces the binary file gma4.bin.
\
\ ******************************************************************************

 ORG CODE_2% - 2        \ Add a two-byte PRG header to the start of the file
 EQUW LOAD_2%           \ that contains the load address

\ ******************************************************************************
\
\       Name: bbcMicroFont
\       Type: Variable
\   Category: text
\    Summary: The character definitions from the BBC Micro's operating system
\             ROM
\
\ ******************************************************************************

.bbcMicroFont

 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000

 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000
 EQUB %00011000
 EQUB %00000000

 EQUB %01101100
 EQUB %01101100
 EQUB %01101100
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000

 EQUB %00110110
 EQUB %00110110
 EQUB %01111111
 EQUB %00110110
 EQUB %01111111
 EQUB %00110110
 EQUB %00110110
 EQUB %00000000

 EQUB %00001100
 EQUB %00111111
 EQUB %01101000
 EQUB %00111110
 EQUB %00001011
 EQUB %01111110
 EQUB %00011000
 EQUB %00000000

 EQUB %01100000
 EQUB %01100110
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %01100110
 EQUB %00000110
 EQUB %00000000

 EQUB %00111000
 EQUB %01101100
 EQUB %01101100
 EQUB %00111000
 EQUB %01101101
 EQUB %01100110
 EQUB %00111011
 EQUB %00000000

 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000

 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %00110000
 EQUB %00110000
 EQUB %00011000
 EQUB %00001100
 EQUB %00000000

 EQUB %00110000
 EQUB %00011000
 EQUB %00001100
 EQUB %00001100
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %00000000

 EQUB %00000000
 EQUB %00011000
 EQUB %01111110
 EQUB %00111100
 EQUB %01111110
 EQUB %00011000
 EQUB %00000000
 EQUB %00000000

 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %01111110
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %00110000

 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %01111110
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000110
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %01100000
 EQUB %00000000
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01101110
 EQUB %01111110
 EQUB %01110110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %00011000
 EQUB %00111000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %01111110
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %00000110
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %01111110
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %00000110
 EQUB %00011100
 EQUB %00000110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %00001100
 EQUB %00011100
 EQUB %00111100
 EQUB %01101100
 EQUB %01111110
 EQUB %00001100
 EQUB %00001100
 EQUB %00000000

 EQUB %01111110
 EQUB %01100000
 EQUB %01111100
 EQUB %00000110
 EQUB %00000110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %00011100
 EQUB %00110000
 EQUB %01100000
 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %01111110
 EQUB %00000110
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %00110000
 EQUB %00110000
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %00111110
 EQUB %00000110
 EQUB %00001100
 EQUB %00111000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %00110000

 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %01100000
 EQUB %00110000
 EQUB %00011000
 EQUB %00001100
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01111110
 EQUB %00000000
 EQUB %01111110
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000

 EQUB %00110000
 EQUB %00011000
 EQUB %00001100
 EQUB %00000110
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %00001100
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000
 EQUB %00011000
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01101110
 EQUB %01101010
 EQUB %01101110
 EQUB %01100000
 EQUB %00111100
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01111110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00000000

 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01111100
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %01111000
 EQUB %01101100
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01101100
 EQUB %01111000
 EQUB %00000000

 EQUB %01111110
 EQUB %01100000
 EQUB %01100000
 EQUB %01111100
 EQUB %01100000
 EQUB %01100000
 EQUB %01111110
 EQUB %00000000

 EQUB %01111110
 EQUB %01100000
 EQUB %01100000
 EQUB %01111100
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100000
 EQUB %01101110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01111110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00000000

 EQUB %01111110
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %01111110
 EQUB %00000000

 EQUB %00111110
 EQUB %00001100
 EQUB %00001100
 EQUB %00001100
 EQUB %00001100
 EQUB %01101100
 EQUB %00111000
 EQUB %00000000

 EQUB %01100110
 EQUB %01101100
 EQUB %01111000
 EQUB %01110000
 EQUB %01111000
 EQUB %01101100
 EQUB %01100110
 EQUB %00000000

 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01111110
 EQUB %00000000

 EQUB %01100011
 EQUB %01110111
 EQUB %01111111
 EQUB %01101011
 EQUB %01101011
 EQUB %01100011
 EQUB %01100011
 EQUB %00000000

 EQUB %01100110
 EQUB %01100110
 EQUB %01110110
 EQUB %01111110
 EQUB %01101110
 EQUB %01100110
 EQUB %01100110
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01111100
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01101010
 EQUB %01101100
 EQUB %00110110
 EQUB %00000000

 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01111100
 EQUB %01101100
 EQUB %01100110
 EQUB %01100110
 EQUB %00000000

 EQUB %00111100
 EQUB %01100110
 EQUB %01100000
 EQUB %00111100
 EQUB %00000110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %01111110
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000

 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00011000
 EQUB %00000000

 EQUB %01100011
 EQUB %01100011
 EQUB %01101011
 EQUB %01101011
 EQUB %01111111
 EQUB %01110111
 EQUB %01100011
 EQUB %00000000

 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00011000
 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %00000000

 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000

 EQUB %01111110
 EQUB %00000110
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %01100000
 EQUB %01111110
 EQUB %00000000

 EQUB %01111100
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %01111100
 EQUB %00000000

 EQUB %00000000
 EQUB %01100000
 EQUB %00110000
 EQUB %00011000
 EQUB %00001100
 EQUB %00000110
 EQUB %00000000
 EQUB %00000000

.closeBracket

 EQUB %00111110         \ ASCII 93 (&5D), replaced by rightArrow
 EQUB %00000110
 EQUB %00000110
 EQUB %00000110
 EQUB %00000110
 EQUB %00000110
 EQUB %00111110
 EQUB %00000000

 EQUB %00011000
 EQUB %00111100
 EQUB %01100110
 EQUB %01000010
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000

.underline

 EQUB %00000000         \ ASCII 95 (&5F), replaced by hyphen
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %11111111

 EQUB %00011100
 EQUB %00110110
 EQUB %00110000
 EQUB %01111100
 EQUB %00110000
 EQUB %00110000
 EQUB %01111110
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00111100
 EQUB %00000110
 EQUB %00111110
 EQUB %01100110
 EQUB %00111110
 EQUB %00000000

 EQUB %01100000
 EQUB %01100000
 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01111100
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00111100
 EQUB %01100110
 EQUB %01100000
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %00000110
 EQUB %00000110
 EQUB %00111110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111110
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00111100
 EQUB %01100110
 EQUB %01111110
 EQUB %01100000
 EQUB %00111100
 EQUB %00000000

 EQUB %00011100
 EQUB %00110000
 EQUB %00110000
 EQUB %01111100
 EQUB %00110000
 EQUB %00110000
 EQUB %00110000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00111110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111110
 EQUB %00000110
 EQUB %00111100

 EQUB %01100000
 EQUB %01100000
 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00000000

 EQUB %00011000
 EQUB %00000000
 EQUB %00111000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00111100
 EQUB %00000000

 EQUB %00011000
 EQUB %00000000
 EQUB %00111000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %01110000

 EQUB %01100000
 EQUB %01100000
 EQUB %01100110
 EQUB %01101100
 EQUB %01111000
 EQUB %01101100
 EQUB %01100110
 EQUB %00000000

 EQUB %00111000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00111100
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00110110
 EQUB %01111111
 EQUB %01101011
 EQUB %01101011
 EQUB %01100011
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01111100
 EQUB %01100110
 EQUB %01100110
 EQUB %01111100
 EQUB %01100000
 EQUB %01100000

 EQUB %00000000
 EQUB %00000000
 EQUB %00111110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111110
 EQUB %00000110
 EQUB %00000111

 EQUB %00000000
 EQUB %00000000
 EQUB %01101100
 EQUB %01110110
 EQUB %01100000
 EQUB %01100000
 EQUB %01100000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %00111110
 EQUB %01100000
 EQUB %00111100
 EQUB %00000110
 EQUB %01111100
 EQUB %00000000

 EQUB %00110000
 EQUB %00110000
 EQUB %01111100
 EQUB %00110000
 EQUB %00110000
 EQUB %00110000
 EQUB %00011100
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111110
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111100
 EQUB %00011000
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01100011
 EQUB %01101011
 EQUB %01101011
 EQUB %01111111
 EQUB %00110110
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01100110
 EQUB %00111100
 EQUB %00011000
 EQUB %00111100
 EQUB %01100110
 EQUB %00000000

 EQUB %00000000
 EQUB %00000000
 EQUB %01100110
 EQUB %01100110
 EQUB %01100110
 EQUB %00111110
 EQUB %00000110
 EQUB %00111100

 EQUB %00000000
 EQUB %00000000
 EQUB %01111110
 EQUB %00001100
 EQUB %00011000
 EQUB %00110000
 EQUB %01111110
 EQUB %00000000

.openCurlyBracket

 EQUB %00001100         \ ASCII 123 (&7B), replaced by chessBoard
 EQUB %00011000
 EQUB %00011000
 EQUB %01110000
 EQUB %00011000
 EQUB %00011000
 EQUB %00001100
 EQUB %00000000

.verticalBar

 EQUB %00011000         \ ASCII 124 (&7C), replaced by chessBoardEnd
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000
 EQUB %00011000
 EQUB %00011000
 EQUB %00011000
 EQUB %00000000

 EQUB %00110000
 EQUB %00011000
 EQUB %00011000
 EQUB %00001110
 EQUB %00011000
 EQUB %00011000
 EQUB %00110000
 EQUB %00000000

 EQUB &FB, &00, &00, &00, &00, &00, &00, &00
 EQUB &30, &18, &0C, &06, &0C, &18, &30, &00

INCLUDE "library/common/main/subroutine/getobjectangles.asm"
INCLUDE "library/common/main/subroutine/getobjpointangles.asm"
INCLUDE "library/common/main/subroutine/drawobject.asm"
INCLUDE "library/common/main/subroutine/gethorizontaldelta.asm"
INCLUDE "library/common/main/subroutine/getverticaldelta.asm"
INCLUDE "library/common/main/subroutine/cleariconsscanner.asm"
INCLUDE "library/common/main/subroutine/printtexttoken.asm"
INCLUDE "library/common/main/subroutine/readkeyboard.asm"
INCLUDE "library/common/main/subroutine/readcharacter.asm"
INCLUDE "library/common/main/subroutine/enablekeyboard.asm"
INCLUDE "library/common/main/subroutine/setcolourpalette.asm"

\ ******************************************************************************
\
\       Name: L869C
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L869C

 EQUB 0

INCLUDE "library/common/main/variable/colourpalettes.asm"
INCLUDE "library/common/main/subroutine/ditherscreenbuffer.asm"

\ ******************************************************************************
\
\       Name: L87B0
\       Type: Variable
\   Category: Screen buffer
\    Summary: ???
\
\ ******************************************************************************

.L87B0

 EQUB 1                                 ; 87B0: 01          .

INCLUDE "library/common/main/subroutine/showgameoverscreen.asm"
INCLUDE "library/common/main/subroutine/decayscreentoblack.asm"
INCLUDE "library/common/main/subroutine/jumptopreview.asm"
INCLUDE "library/common/main/subroutine/spawntitleobject.asm"
INCLUDE "library/common/main/variable/ztitleobject.asm"
INCLUDE "library/common/main/subroutine/previewlandscape.asm"
INCLUDE "library/common/main/variable/titleviewerpitch.asm"
INCLUDE "library/common/main/variable/ytitleobject.asm"
INCLUDE "library/common/main/variable/titleobjectyaw.asm"
INCLUDE "library/common/main/variable/titlevieweryaw.asm"
INCLUDE "library/common/main/subroutine/drawtitleobjects.asm"
INCLUDE "library/common/main/subroutine/drawtitleobject.asm"
INCLUDE "library/common/main/subroutine/playmusic.asm"

 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ These bytes appear to be
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ unused
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ These values are workspace
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ noise and have no meaning
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &BF, &00, &00

\ ******************************************************************************
\
\       Name: ConfigureMachine
\       Type: Subroutine
\   Category: Setup
\    Summary: ???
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
                        \   * Screen memory is from &5C00 to &5FFF
                        \
                        \   * Character memory is from &6000 to 627FF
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

\ ******************************************************************************
\
\       Name: UpdateFont
\       Type: Subroutine
\   Category: Setup
\    Summary: Replace four character definitions in the BBC Micro font with new
\             definitions
\
\ ******************************************************************************

.UpdateFont

 LDX #7                 \ Each character definition in the font consists of
                        \ eight bytes, one for each pixel row, so set a byte
                        \ counter in X

.upfn1

 LDA rightArrow,X       \ Set the X-th byte of the close square bracket
 STA closeBracket,X     \ character definition to the X-th byte of the right
                        \ arrow character definition

 LDA hyphen,X           \ Set the X-th byte of the underline character
 STA underline,X        \ definition to the X-th byte of the hyphen character
                        \ definition

 LDA chessBoard,X       \ Set the X-th byte of the open curly bracket character
 STA openCurlyBracket,X \ definition to the X-th byte of the chess board
                        \ character definition ???

 LDA chessBoardEnd,X    \ Set the X-th byte of the vertical bar character
 STA verticalBar,X      \ definition to the X-th byte of the chess board end
                        \ character definition ???

 DEX                    \ Decrement the byte counter

 BPL upfn1              \ Loop back until we have set all eight rows of each
                        \ character definition

 RTS                    \ Return from the subroutine

\ ******************************************************************************
\
\       Name: rightArrow
\       Type: Variable
\   Category: Text
\    Summary: A replacement character definition for the close square bracket
\             character in the BBC Micro font at ASCII 93 (&5D)
\
\ ******************************************************************************

.rightArrow

 EQUB %00000000
 EQUB %00001000
 EQUB %00000100
 EQUB %00111110
 EQUB %00000100
 EQUB %00001000
 EQUB %00000000
 EQUB %00000000

\ ******************************************************************************
\
\       Name: hyphen
\       Type: Variable
\   Category: Text
\    Summary: A replacement character definition for the underline character in
\             the BBC Micro font at ASCII 95 (&5F)
\
\ ******************************************************************************

.hyphen

 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %01111100
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000

\ ******************************************************************************
\
\       Name: chessBoard
\       Type: Variable
\   Category: Text
\    Summary: A replacement character definition for the open curly bracket
\             character in the BBC Micro font at ASCII 123 (&7B)
\
\ ******************************************************************************

.chessBoard

 EQUB %11110000
 EQUB %11110000
 EQUB %00001111
 EQUB %00001111
 EQUB %00001111
 EQUB %11110000
 EQUB %11110000
 EQUB %00000000

\ ******************************************************************************
\
\       Name: chessBoardEnd
\       Type: Variable
\   Category: Text
\    Summary: A replacement character definition for the vertical bar character
\             in the BBC Micro font at ASCII 124 (&7C)
\
\ ******************************************************************************

.chessBoardEnd

 EQUB %11110000
 EQUB %11110000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %11110000
 EQUB %11110000
 EQUB %00000000

\ ******************************************************************************
\
\       Name: SetScreenAddresses
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set the addresses of character and screen memory for the game's
\             multicolour text mode
\
\ ******************************************************************************

.SetScreenAddresses

 LDA #0                 \ Set VIC register &20 to set the border colour to the
 STA VIC+&20            \ colour number in bits 0-3 (i.e. colour 0, black)

 SEI                    \ Disable interrupts while we configure the VIC-II and
                        \ CIA chips

 LDA CIA2+&02           \ Set bits 0-1 of CIA2 port A to the output direction
 ORA #%00000011         \ so we can write to the VIC-II bank selector, which is
 STA CIA2+&02           \ mapped here (0 means input, 1 means output)

 LDA CIA2+&00           \ Set bits 0-1 of CIA2 port A to configure the VIC-II to
 AND #%11111100         \ use bank 1 (&4000 to &7FFF)
 ORA #%00000010         \
 STA CIA2+&00           \ The bank number is inverted, so setting bits 0-1 to
                        \ %10 actually sets bank %01

 LDA #%01111000         \ Set VIC register &18 to set the following:
 STA VIC+&18            \
                        \   * Bits 1-3 = %100, so set the address of character
                        \     memory to offset &2000 to &27FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &6000 to &67FF)
                        \
                        \   * Bits 4-7 = %0111, so set the address of screen
                        \     memory to offset &1C00 to &1FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &5C00 to
                        \     &5FFF)

 CLI                    \ Enable interrupts again

 RTS                    \ Return from the subroutine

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

\ ******************************************************************************
\
\       Name: SetScreenMemory
\       Type: Subroutine
\   Category: Graphics
\    Summary: Set up screen memory so that each page gets filled with character
\             numbers 0, 1, 2, 3, 4, ... 252, 253, 254, 255
\
\ ******************************************************************************

.SetScreenMemory

 LDA #6                 \ Set VIC register &21 to set the background colour to
 STA VIC+&21            \ the colour number in bits 0-3 (i.e. colour 6, blue)

 LDA #0                 \ Set VIC register &22 to set extra background colour #1
 STA VIC+&22            \ to the colour number in bits 0-3 (i.e. colour 0,
                        \ black)

 LDA #1                 \ Set VIC register &23 to set extra background colour #2
 STA VIC+&23            \ to the colour number in bits 0-3 (i.e. colour 1,
                        \ white)

                        \ We now set the character numbers in screen memory to
                        \ the offset within the page, so each page gets filled
                        \ with 0, 1, 2, 3, 4, ... 252, 253, 254, 255

 LDX #0                 \ Set X to use as the offset into each page

.schr1

 TXA                    \ Set A to the offset in X

 STA SCREEN_RAM+&400,X  \ Set the number of the character at offset X within
 STA SCREEN_RAM+&500,X  \ each page of screen memory to the offset within that
 STA SCREEN_RAM+&600,X  \ page
 STA SCREEN_RAM+&700,X
 STA SCREEN_RAM,X
 STA SCREEN_RAM+&100,X
 STA SCREEN_RAM+&200,X
 STA SCREEN_RAM+&300,X

 DEX                    \ Decrement the offset

 BNE schr1              \ Loop back until we have filled all eight pages with
                        \ ascending character numbers

 RTS                    \ Return from the subroutine

 EQUB &60               \ This byte appears to be unused

\ ******************************************************************************
\
\       Name: L8A65
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8A65

 EQUB &00, &55, &AA, &FF                ; 8A65: 00 55 AA... .U.

\ ******************************************************************************
\
\       Name: L8A69
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8A69

 EQUB 0                                 ; 8A69: 00          .

\ ******************************************************************************
\
\       Name: L8A6A
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8A6A

 EQUB 0                                 ; 8A6A: 00          .

\ ******************************************************************************
\
\       Name: HandleOSWRCH
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWRCH

 STA L8CEB                              ; 8A6B: 8D EB 8C    ...
 STX L8CEC                              ; 8A6E: 8E EC 8C    ...
 STY L8CED                              ; 8A71: 8C ED 8C    ...
 LDA L8A69                              ; 8A74: AD 69 8A    .i.
 BNE C8A7F                              ; 8A77: D0 06       ..
 LDA L8CEB                              ; 8A79: AD EB 8C    ...
 JMP C8B13                              ; 8A7C: 4C 13 8B    L..

.C8A7F

 INC L8A6A                              ; 8A7F: EE 6A 8A    .j.
 CMP #&19                               ; 8A82: C9 19       ..
 BNE C8A99                              ; 8A84: D0 13       ..
 LDA L8A6A                              ; 8A86: AD 6A 8A    .j.
 CMP #5                                 ; 8A89: C9 05       ..
 BNE C8A96                              ; 8A8B: D0 09       ..
 LDA L8CEB                              ; 8A8D: AD EB 8C    ...
 STA L8CB5                              ; 8A90: 8D B5 8C    ...
 JMP C8B0B                              ; 8A93: 4C 0B 8B    L..

.C8A96

 JMP C8C85                              ; 8A96: 4C 85 8C    L..

.C8A99

 CMP #&1F                               ; 8A99: C9 1F       ..
 BNE C8AB7                              ; 8A9B: D0 1A       ..
 LDA L8A6A                              ; 8A9D: AD 6A 8A    .j.
 CMP #2                                 ; 8AA0: C9 02       ..
 BEQ C8AAE                              ; 8AA2: F0 0A       ..
 LDA L8CEB                              ; 8AA4: AD EB 8C    ...
 ASL A                                  ; 8AA7: 0A          .
 STA L8CE5                              ; 8AA8: 8D E5 8C    ...
 JMP C8B10                              ; 8AAB: 4C 10 8B    L..

.C8AAE

 LDA L8CEB                              ; 8AAE: AD EB 8C    ...
 STA L8CE6                              ; 8AB1: 8D E6 8C    ...
 JMP C8B0B                              ; 8AB4: 4C 0B 8B    L..

.C8AB7

 CMP #&12                               ; 8AB7: C9 12       ..
 BNE C8AF1                              ; 8AB9: D0 36       .6
 LDA L8A6A                              ; 8ABB: AD 6A 8A    .j.
 CMP #1                                 ; 8ABE: C9 01       ..
 BEQ C8B10                              ; 8AC0: F0 4E       .N
 LDX L8CEB                              ; 8AC2: AE EB 8C    ...
 BPL C8ADE                              ; 8AC5: 10 17       ..
 TXA                                    ; 8AC7: 8A          .
 AND #&7F                               ; 8AC8: 29 7F       ).
 TAX                                    ; 8ACA: AA          .
 LDA L8A65,X                            ; 8ACB: BD 65 8A    .e.
 STA L8CB4                              ; 8ACE: 8D B4 8C    ...
 LDX L8CAF                              ; 8AD1: AE AF 8C    ...
 CPX #5                                 ; 8AD4: E0 05       ..
 BNE C8AEE                              ; 8AD6: D0 16       ..
 STA L8CE4                              ; 8AD8: 8D E4 8C    ...
 JMP C8B0B                              ; 8ADB: 4C 0B 8B    L..

.C8ADE

 LDA L8A65,X                            ; 8ADE: BD 65 8A    .e.
 STA L8CB3                              ; 8AE1: 8D B3 8C    ...
 LDX L8CAF                              ; 8AE4: AE AF 8C    ...
 CPX #5                                 ; 8AE7: E0 05       ..
 BNE C8AEE                              ; 8AE9: D0 03       ..
 STA L8CE3                              ; 8AEB: 8D E3 8C    ...

.C8AEE

 JMP C8B0B                              ; 8AEE: 4C 0B 8B    L..

.C8AF1

 CMP #&11                               ; 8AF1: C9 11       ..
 BNE C8B0B                              ; 8AF3: D0 16       ..
 LDA L8CEB                              ; 8AF5: AD EB 8C    ...
 AND #&7F                               ; 8AF8: 29 7F       ).
 TAX                                    ; 8AFA: AA          .
 LDA L8A65,X                            ; 8AFB: BD 65 8A    .e.
 STA L8CB2                              ; 8AFE: 8D B2 8C    ...
 LDX L8CAF                              ; 8B01: AE AF 8C    ...
 CPX #4                                 ; 8B04: E0 04       ..
 BNE C8B0B                              ; 8B06: D0 03       ..
 STA L8CE4                              ; 8B08: 8D E4 8C    ...

.C8B0B

 LDA #0                                 ; 8B0B: A9 00       ..
 STA L8A69                              ; 8B0D: 8D 69 8A    .i.

.C8B10

 JMP C8C85                              ; 8B10: 4C 85 8C    L..

.C8B13

 CMP #&1F                               ; 8B13: C9 1F       ..
 BEQ C8B23                              ; 8B15: F0 0C       ..
 CMP #&12                               ; 8B17: C9 12       ..
 BEQ C8B23                              ; 8B19: F0 08       ..
 CMP #&19                               ; 8B1B: C9 19       ..
 BEQ C8B23                              ; 8B1D: F0 04       ..
 CMP #&11                               ; 8B1F: C9 11       ..
 BNE C8B2E                              ; 8B21: D0 0B       ..

.C8B23

 STA L8A69                              ; 8B23: 8D 69 8A    .i.
 LDA #0                                 ; 8B26: A9 00       ..
 STA L8A6A                              ; 8B28: 8D 6A 8A    .j.
 JMP C8C85                              ; 8B2B: 4C 85 8C    L..

.C8B2E

 CMP #9                                 ; 8B2E: C9 09       ..
 BNE C8B44                              ; 8B30: D0 12       ..
 LDA L8CE5                              ; 8B32: AD E5 8C    ...
 CLC                                    ; 8B35: 18          .
 ADC #2                                 ; 8B36: 69 02       i.
 CMP #&28 ; '('                         ; 8B38: C9 28       .(
 BCC C8B3E                              ; 8B3A: 90 02       ..
 LDA #0                                 ; 8B3C: A9 00       ..

.C8B3E

 STA L8CE5                              ; 8B3E: 8D E5 8C    ...
 JMP C8C85                              ; 8B41: 4C 85 8C    L..

.C8B44

 CMP #8                                 ; 8B44: C9 08       ..
 BNE C8B62                              ; 8B46: D0 1A       ..
 DEC L8CE5                              ; 8B48: CE E5 8C    ...
 DEC L8CE5                              ; 8B4B: CE E5 8C    ...
 BPL C8B5F                              ; 8B4E: 10 0F       ..
 DEC L8CE6                              ; 8B50: CE E6 8C    ...
 BPL C8B5A                              ; 8B53: 10 05       ..
 LDA #&18                               ; 8B55: A9 18       ..
 STA L8CE6                              ; 8B57: 8D E6 8C    ...

.C8B5A

 LDA #&26 ; '&'                         ; 8B5A: A9 26       .&
 STA L8CE5                              ; 8B5C: 8D E5 8C    ...

.C8B5F

 JMP C8C85                              ; 8B5F: 4C 85 8C    L..

.C8B62

 CMP #&0A                               ; 8B62: C9 0A       ..
 BNE C8B6C                              ; 8B64: D0 06       ..
 JSR sub_C8C8F                          ; 8B66: 20 8F 8C     ..
 JMP C8C85                              ; 8B69: 4C 85 8C    L..

.C8B6C

 CMP #&0D                               ; 8B6C: C9 0D       ..
 BNE C8B78                              ; 8B6E: D0 08       ..
 LDA #0                                 ; 8B70: A9 00       ..
 STA L8CE5                              ; 8B72: 8D E5 8C    ...
 JMP C8C85                              ; 8B75: 4C 85 8C    L..

.C8B78

 CMP #&20 ; ' '                         ; 8B78: C9 20       .
 BCS C8BB2                              ; 8B7A: B0 36       .6
 CMP #4                                 ; 8B7C: C9 04       ..
 BNE C8B97                              ; 8B7E: D0 17       ..
 STA L8CAF                              ; 8B80: 8D AF 8C    ...
 LDA #0                                 ; 8B83: A9 00       ..
 STA L8CB0                              ; 8B85: 8D B0 8C    ...
 LDA L8CB2                              ; 8B88: AD B2 8C    ...
 STA L8CE4                              ; 8B8B: 8D E4 8C    ...
 LDA L8CB1                              ; 8B8E: AD B1 8C    ...
 STA L8CE3                              ; 8B91: 8D E3 8C    ...
 JMP C8C85                              ; 8B94: 4C 85 8C    L..

.C8B97

 CMP #5                                 ; 8B97: C9 05       ..
 BNE C8BAF                              ; 8B99: D0 14       ..
 STA L8CAF                              ; 8B9B: 8D AF 8C    ...
 LDA #&FF                               ; 8B9E: A9 FF       ..
 STA L8CB0                              ; 8BA0: 8D B0 8C    ...
 LDA L8CB4                              ; 8BA3: AD B4 8C    ...
 STA L8CE4                              ; 8BA6: 8D E4 8C    ...
 LDA L8CB3                              ; 8BA9: AD B3 8C    ...
 STA L8CE3                              ; 8BAC: 8D E3 8C    ...

.C8BAF

 JMP C8C85                              ; 8BAF: 4C 85 8C    L..

.C8BB2

 CMP #&7F                               ; 8BB2: C9 7F       ..
 BNE C8BD5                              ; 8BB4: D0 1F       ..
 LDA #8                                 ; 8BB6: A9 08       ..
 JSR HandleOSWRCH                          ; 8BB8: 20 6B 8A     k.
 LDA L8CB0                              ; 8BBB: AD B0 8C    ...
 PHA                                    ; 8BBE: 48          H
 LDA #0                                 ; 8BBF: A9 00       ..
 STA L8CB0                              ; 8BC1: 8D B0 8C    ...
 LDA #&20 ; ' '                         ; 8BC4: A9 20       .
 JSR HandleOSWRCH                          ; 8BC6: 20 6B 8A     k.
 PLA                                    ; 8BC9: 68          h
 STA L8CB0                              ; 8BCA: 8D B0 8C    ...
 LDA #8                                 ; 8BCD: A9 08       ..
 JSR HandleOSWRCH                          ; 8BCF: 20 6B 8A     k.
 JMP C8C85                              ; 8BD2: 4C 85 8C    L..

.C8BD5

 CMP #&80                               ; 8BD5: C9 80       ..
 BCC C8BDC                              ; 8BD7: 90 03       ..
 JMP C8C85                              ; 8BD9: 4C 85 8C    L..

.C8BDC

 STA L00F0                              ; 8BDC: 85 F0       ..
 LDA #0                                 ; 8BDE: A9 00       ..
 ASL L00F0                              ; 8BE0: 06 F0       ..
 ROL A                                  ; 8BE2: 2A          *
 ASL L00F0                              ; 8BE3: 06 F0       ..
 ROL A                                  ; 8BE5: 2A          *
 ASL L00F0                              ; 8BE6: 06 F0       ..
 ROL A                                  ; 8BE8: 2A          *
 CLC                                    ; 8BE9: 18          .
 ADC #&80                               ; 8BEA: 69 80       i.
 STA &00F1                              ; 8BEC: 85 F1       ..
 LDA L8CE6                              ; 8BEE: AD E6 8C    ...
 ASL A                                  ; 8BF1: 0A          .
 ASL A                                  ; 8BF2: 0A          .
 CLC                                    ; 8BF3: 18          .
 ADC L8CE6                              ; 8BF4: 6D E6 8C    m..
 STA L8CE7                              ; 8BF7: 8D E7 8C    ...
 LDA #0                                 ; 8BFA: A9 00       ..
 ASL L8CE7                              ; 8BFC: 0E E7 8C    ...
 ROL A                                  ; 8BFF: 2A          *
 ASL L8CE7                              ; 8C00: 0E E7 8C    ...
 ROL A                                  ; 8C03: 2A          *
 ASL L8CE7                              ; 8C04: 0E E7 8C    ...
 ROL A                                  ; 8C07: 2A          *
 STA L8CE8                              ; 8C08: 8D E8 8C    ...
 LDA L8CE7                              ; 8C0B: AD E7 8C    ...
 CLC                                    ; 8C0E: 18          .
 ADC L8CE5                              ; 8C0F: 6D E5 8C    m..
 STA L8CE1                              ; 8C12: 8D E1 8C    ...
 STA L00F2                        ; 8C15: 85 F2       ..
 LDA L8CE8                              ; 8C17: AD E8 8C    ...
 ADC #0                                 ; 8C1A: 69 00       i.
 STA L8CE2                              ; 8C1C: 8D E2 8C    ...
 ADC #&CC                               ; 8C1F: 69 CC       i.
 STA L00F3                              ; 8C21: 85 F3       ..
 LDA L8CE2                              ; 8C23: AD E2 8C    ...
 ASL L8CE1                              ; 8C26: 0E E1 8C    ...
 ROL A                                  ; 8C29: 2A          *
 ASL L8CE1                              ; 8C2A: 0E E1 8C    ...
 ROL A                                  ; 8C2D: 2A          *
 ASL L8CE1                              ; 8C2E: 0E E1 8C    ...
 ROL A                                  ; 8C31: 2A          *
 CLC                                    ; 8C32: 18          .
 ADC #&E0                               ; 8C33: 69 E0       i.
 STA L00F5                              ; 8C35: 85 F5       ..
 LDA L8CE1                              ; 8C37: AD E1 8C    ...
 STA L00F4                        ; 8C3A: 85 F4       ..
 LDY #7                                 ; 8C3C: A0 07       ..
 BIT L8CB5                              ; 8C3E: 2C B5 8C    ,..
 BPL C8C46                              ; 8C41: 10 03       ..
 INC L00F4                        ; 8C43: E6 F4       ..
 DEY                                    ; 8C45: 88          .              ; Y=&06

.C8C46

 LDA (L00F0),Y                          ; 8C46: B1 F0       ..
 LSR A                                  ; 8C48: 4A          J
 LSR A                                  ; 8C49: 4A          J
 LSR A                                  ; 8C4A: 4A          J
 LSR A                                  ; 8C4B: 4A          J
 TAX                                    ; 8C4C: AA          .
 JSR sub_C8CB6                          ; 8C4D: 20 B6 8C     ..
 DEY                                    ; 8C50: 88          .
 BPL C8C46                              ; 8C51: 10 F3       ..
 LDA L00F4                        ; 8C53: A5 F4       ..
 CLC                                    ; 8C55: 18          .
 ADC #8                                 ; 8C56: 69 08       i.
 STA L00F4                        ; 8C58: 85 F4       ..
 LDA L00F5                              ; 8C5A: A5 F5       ..
 ADC #0                                 ; 8C5C: 69 00       i.
 STA L00F5                              ; 8C5E: 85 F5       ..
 LDY #7                                 ; 8C60: A0 07       ..
 BIT L8CB5                              ; 8C62: 2C B5 8C    ,..
 BPL C8C68                              ; 8C65: 10 01       ..
 DEY                                    ; 8C67: 88          .              ; Y=&06

.C8C68

 LDA (L00F0),Y                          ; 8C68: B1 F0       ..
 AND #&0F                               ; 8C6A: 29 0F       ).
 TAX                                    ; 8C6C: AA          .
 JSR sub_C8CB6                          ; 8C6D: 20 B6 8C     ..
 DEY                                    ; 8C70: 88          .
 BPL C8C68                              ; 8C71: 10 F5       ..
 LDA L8CE5                              ; 8C73: AD E5 8C    ...
 CLC                                    ; 8C76: 18          .
 ADC #2                                 ; 8C77: 69 02       i.
 CMP #&28 ; '('                         ; 8C79: C9 28       .(
 BCC C8C82                              ; 8C7B: 90 05       ..
 JSR sub_C8C8F                          ; 8C7D: 20 8F 8C     ..
 LDA #0                                 ; 8C80: A9 00       ..

.C8C82

 STA L8CE5                              ; 8C82: 8D E5 8C    ...

.C8C85

 LDA L8CEB                              ; 8C85: AD EB 8C    ...
 LDX L8CEC                              ; 8C88: AE EC 8C    ...
 LDY L8CED                              ; 8C8B: AC ED 8C    ...
 RTS                                    ; 8C8E: 60          `

\ ******************************************************************************
\
\       Name: sub_C8C8F
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.sub_C8C8F

 LDA L8CE6                              ; 8C8F: AD E6 8C    ...
 CLC                                    ; 8C92: 18          .
 ADC #1                                 ; 8C93: 69 01       i.
 CMP #&19                               ; 8C95: C9 19       ..
 BCC C8C9B                              ; 8C97: 90 02       ..
 LDA #0                                 ; 8C99: A9 00       ..

.C8C9B

 STA L8CE6                              ; 8C9B: 8D E6 8C    ...
 RTS                                    ; 8C9E: 60          `

\ ******************************************************************************
\
\       Name: L8C9F
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8C9F

 EQUB &00, &03, &0C, &0F, &30, &33, &3C, &3F
 EQUB &C0, &C3, &CC, &CF, &F0, &F3, &FC, &FF

\ ******************************************************************************
\
\       Name: L8CAF
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CAF

 EQUB 4

\ ******************************************************************************
\
\       Name: L8CB0
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CB0

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CB1
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CB1

 EQUB &FF

\ ******************************************************************************
\
\       Name: L8CB2
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CB2

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CB3
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CB3

 EQUB &FF

\ ******************************************************************************
\
\       Name: L8CB4
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CB4

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CB5
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CB5

 EQUB 0

\ ******************************************************************************
\
\       Name: sub_C8CB6
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.sub_C8CB6

 LDA L8C9F,X                            ; 8CB6: BD 9F 8C    ...
 STA L8CEE                              ; 8CB9: 8D EE 8C    ...
 EOR #&FF                               ; 8CBC: 49 FF       I.
 STA L8CE8                              ; 8CBE: 8D E8 8C    ...
 AND (L00F4),Y                    ; 8CC1: 31 F4       1.
 AND L8CB0                              ; 8CC3: 2D B0 8C    -..
 STA L8CE7                              ; 8CC6: 8D E7 8C    ...
 LDA L8CE8                              ; 8CC9: AD E8 8C    ...
 AND L8CE4                              ; 8CCC: 2D E4 8C    -..
 ORA L8CE7                              ; 8CCF: 0D E7 8C    ...
 STA L8CE7                              ; 8CD2: 8D E7 8C    ...
 LDA L8CEE                              ; 8CD5: AD EE 8C    ...
 AND L8CE3                              ; 8CD8: 2D E3 8C    -..
 ORA L8CE7                              ; 8CDB: 0D E7 8C    ...
 STA (L00F4),Y                    ; 8CDE: 91 F4       ..
 RTS                                    ; 8CE0: 60          `

\ ******************************************************************************
\
\       Name: L8CE1
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE1

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CE2
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE2

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CE3
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE3

 EQUB &FF

\ ******************************************************************************
\
\       Name: L8CE4
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE4

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CE5
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE5

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CE6
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE6

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CE7
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE7

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CE8
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE8

 EQUB 0

 EQUB &00, &00          \ These bytes appear to be unused

\ ******************************************************************************
\
\       Name: L8CEB
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CEB

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CEC
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CEC

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CED
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CED

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CEE
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CEE

 EQUB 0                                 ; 8CEE: 00          .

\ ******************************************************************************
\
\       Name: L8CEF
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CEF

 EQUB 0                                 ; 8CEF: 00          .

\ ******************************************************************************
\
\       Name: L8CF0
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CF0

 EQUB 0, 0, 2, 5, 7, 6, 4, 3, 1         ; 8CF0: 00 00 02... ...

\ ******************************************************************************
\
\       Name: sub_C8CF9
\       Type: Subroutine
\   Category: Keyboard
\    Summary: ???
\
\ ******************************************************************************

.sub_C8CF9

 SEI                                    ; 8CF9: 78          x
 LDA #&FF                               ; 8CFA: A9 FF       ..
 STA CIA1+&02                              ; 8CFC: 8D 02 DC    ...
 LDA #0                                 ; 8CFF: A9 00       ..
 STA CIA1+&03                              ; 8D01: 8D 03 DC    ...
 TXA                                    ; 8D04: 8A          .
 AND #7                                 ; 8D05: 29 07       ).
 TAY                                    ; 8D07: A8          .
 LDA L8D24,Y                            ; 8D08: B9 24 8D    .$.
 EOR #&FF                               ; 8D0B: 49 FF       I.
 STA CIA1+&00                              ; 8D0D: 8D 00 DC    ...
 TXA                                    ; 8D10: 8A          .
 LSR A                                  ; 8D11: 4A          J
 LSR A                                  ; 8D12: 4A          J
 LSR A                                  ; 8D13: 4A          J
 TAY                                    ; 8D14: A8          .
 LDX #0                                 ; 8D15: A2 00       ..
 LDA CIA1+&01                              ; 8D17: AD 01 DC    ...
 EOR #&FF                               ; 8D1A: 49 FF       I.
 AND L8D24,Y                            ; 8D1C: 39 24 8D    9$.
 BEQ C8D22                              ; 8D1F: F0 01       ..
 DEX                                    ; 8D21: CA          .              ; X=&FF

.C8D22

 CLI                                    ; 8D22: 58          X
 RTS                                    ; 8D23: 60          `

\ ******************************************************************************
\
\       Name: L8D24
\       Type: Variable
\   Category: Keyboard
\    Summary: ???
\
\ ******************************************************************************

.L8D24

 EQUB &01, &02, &04, &08, &10, &20, &40, &80

\ ******************************************************************************
\
\       Name: xxx
\       Type: Subroutine
\   Category: Keyboard
\    Summary: ???
\
\ ******************************************************************************

.HandleOSRDCH

 STX L8CEC                              ; 8D2C: 8E EC 8C    ...
 STY L8CED                              ; 8D2F: 8C ED 8C    ...

.loop_C8D32

 LDX L8CF0                              ; 8D32: AE F0 8C    ...
 JSR sub_C8CF9                              ; 8D35: 20 F9 8C     ..
 BMI loop_C8D32                         ; 8D38: 30 F8       0.

.C8D3A

 LDA #0                                 ; 8D3A: A9 00       ..
 STA L8CEF                              ; 8D3C: 8D EF 8C    ...
 LDX #&39 ; '9'                         ; 8D3F: A2 39       .9
 JSR sub_C8CF9                              ; 8D41: 20 F9 8C     ..
 BMI C8D52                              ; 8D44: 30 0C       0.
 LDX #&26 ; '&'                         ; 8D46: A2 26       .&
 JSR sub_C8CF9                              ; 8D48: 20 F9 8C     ..
 BMI C8D52                              ; 8D4B: 30 05       0.
 LDA #&40 ; '@'                         ; 8D4D: A9 40       .@
 STA L8CEF                              ; 8D4F: 8D EF 8C    ...

.C8D52

 LDX #&3F ; '?'                         ; 8D52: A2 3F       .?

.loop_C8D54

 STX L8CE7                              ; 8D54: 8E E7 8C    ...
 CPX #&39 ; '9'                         ; 8D57: E0 39       .9
 BEQ C8D64                              ; 8D59: F0 09       ..
 CPX #&26 ; '&'                         ; 8D5B: E0 26       .&
 BEQ C8D64                              ; 8D5D: F0 05       ..
 JSR sub_C8CF9                              ; 8D5F: 20 F9 8C     ..
 BMI C8D6C                              ; 8D62: 30 08       0.

.C8D64

 LDX L8CE7                              ; 8D64: AE E7 8C    ...
 DEX                                    ; 8D67: CA          .
 BPL loop_C8D54                         ; 8D68: 10 EA       ..
 BMI C8D3A                              ; 8D6A: 30 CE       0.             ; ALWAYS branch

.C8D6C

 LDA L8CE7                              ; 8D6C: AD E7 8C    ...
 STA L8CF0                              ; 8D6F: 8D F0 8C    ...
 ORA L8CEF                              ; 8D72: 0D EF 8C    ...
 TAX                                    ; 8D75: AA          .
 LDA L8FB3,X                            ; 8D76: BD B3 8F    ...
 LDX L8CEC                              ; 8D79: AE EC 8C    ...
 LDY L8CED                              ; 8D7C: AC ED 8C    ...
 CLC                                    ; 8D7F: 18          .
 RTS                                    ; 8D80: 60          `

\ ******************************************************************************
\
\       Name: HandleOSWORD
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWORD

 CMP #&0A                               ; 8D81: C9 0A       ..
 BEQ HandleOSWORD10                              ; 8D83: F0 05       ..
 CMP #7                                 ; 8D85: C9 07       ..
 BEQ HandleOSWORD7                              ; 8D87: F0 2B       .+
 RTS                                    ; 8D89: 60          `

\ ******************************************************************************
\
\       Name: HandleOSWORD10
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWORD10

 STY L00F3                              ; 8D8A: 84 F3       ..
 STX L00F2                        ; 8D8C: 86 F2       ..
 LDY #0                                 ; 8D8E: A0 00       ..
 LDA (L00F2),Y                    ; 8D90: B1 F2       ..
 STA L00F0                              ; 8D92: 85 F0       ..
 LDA #0                                 ; 8D94: A9 00       ..
 ASL L00F0                              ; 8D96: 06 F0       ..
 ROL A                                  ; 8D98: 2A          *
 ASL L00F0                              ; 8D99: 06 F0       ..
 ROL A                                  ; 8D9B: 2A          *
 ASL L00F0                              ; 8D9C: 06 F0       ..
 ROL A                                  ; 8D9E: 2A          *
 CLC                                    ; 8D9F: 18          .
 ADC #&80                               ; 8DA0: 69 80       i.
 STA L00F1                              ; 8DA2: 85 F1       ..
 INC L00F2                        ; 8DA4: E6 F2       ..
 BNE C8DAA                              ; 8DA6: D0 02       ..
 INC L00F3                              ; 8DA8: E6 F3       ..

.C8DAA

 LDY #7                                 ; 8DAA: A0 07       ..

.loop_C8DAC

 LDA (L00F0),Y                          ; 8DAC: B1 F0       ..
 STA (L00F2),Y                    ; 8DAE: 91 F2       ..
 DEY                                    ; 8DB0: 88          .
 BPL loop_C8DAC                         ; 8DB1: 10 F9       ..
 RTS                                    ; 8DB3: 60          `

\ ******************************************************************************
\
\       Name: HandleOSWORD7
\       Type: Subroutine
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWORD7

 STX L00F6                         ; 8DB4: 86 F6       ..
 STY L00F7                              ; 8DB6: 84 F7       ..
 LDY #0                                 ; 8DB8: A0 00       ..
 LDA (L00F6),Y                     ; 8DBA: B1 F6       ..
 TAX                                    ; 8DBC: AA          .
 STA L8E83                              ; 8DBD: 8D 83 8E    ...
 LDA #&80                               ; 8DC0: A9 80       ..
 STA L8E96,X                            ; 8DC2: 9D 96 8E    ...
 STA L8E86,X                            ; 8DC5: 9D 86 8E    ...
 LDA L8EBB,X                            ; 8DC8: BD BB 8E    ...
 TAX                                    ; 8DCB: AA          .
 LDY #1                                 ; 8DCC: A0 01       ..
 LDA (L00F6),Y                     ; 8DCE: B1 F6       ..
 AND #&FE                               ; 8DD0: 29 FE       ).
 STA SID+&04,X                            ; 8DD2: 9D 04 D4    ...
 LDY #2                                 ; 8DD5: A0 02       ..
 LDA (L00F6),Y                     ; 8DD7: B1 F6       ..
 STA SID+&05,X                            ; 8DD9: 9D 05 D4    ...
 LDY #3                                 ; 8DDC: A0 03       ..
 LDA (L00F6),Y                     ; 8DDE: B1 F6       ..
 STA SID+&06,X                            ; 8DE0: 9D 06 D4    ...
 LDA #0                                 ; 8DE3: A9 00       ..
 STA SID+&02,X                            ; 8DE5: 9D 02 D4    ...
 LDY #5                                 ; 8DE8: A0 05       ..
 LDA (L00F6),Y                     ; 8DEA: B1 F6       ..
 STA L8E82                              ; 8DEC: 8D 82 8E    ...
 AND #&0F                               ; 8DEF: 29 0F       ).
 STA SID+&03,X                            ; 8DF1: 9D 03 D4    ...
 LDY #4                                 ; 8DF4: A0 04       ..
 LDA (L00F6),Y                     ; 8DF6: B1 F6       ..
 TAY                                    ; 8DF8: A8          .
 LDA L9033,Y                            ; 8DF9: B9 33 90    .3.
 STA L8E80                              ; 8DFC: 8D 80 8E    ...
 LDA L9133,Y                            ; 8DFF: B9 33 91    .3.
 BIT L8E82                              ; 8E02: 2C 82 8E    ,..
 BPL C8E1A                              ; 8E05: 10 13       ..
 PHA                                    ; 8E07: 48          H
 LDA L8E82                              ; 8E08: AD 82 8E    ...
 LSR A                                  ; 8E0B: 4A          J
 LSR A                                  ; 8E0C: 4A          J
 LSR A                                  ; 8E0D: 4A          J
 LSR A                                  ; 8E0E: 4A          J
 AND #7                                 ; 8E0F: 29 07       ).
 TAY                                    ; 8E11: A8          .
 PLA                                    ; 8E12: 68          h

.loop_C8E13

 LSR A                                  ; 8E13: 4A          J
 ROR L8E80                              ; 8E14: 6E 80 8E    n..
 DEY                                    ; 8E17: 88          .
 BPL loop_C8E13                         ; 8E18: 10 F9       ..

.C8E1A

 STA SID+&01,X                            ; 8E1A: 9D 01 D4    ...
 LDA L8E80                              ; 8E1D: AD 80 8E    ...
 STA SID+&00,X                            ; 8E20: 9D 00 D4    ...
 LDY #1                                 ; 8E23: A0 01       ..
 LDA (L00F6),Y                     ; 8E25: B1 F6       ..
 STA SID+&04,X                            ; 8E27: 9D 04 D4    ...
 LDX L8E83                              ; 8E2A: AE 83 8E    ...
 LDY #1                                 ; 8E2D: A0 01       ..
 LDA (L00F6),Y                     ; 8E2F: B1 F6       ..
 AND #&FE                               ; 8E31: 29 FE       ).
 STA L8EA2,X                            ; 8E33: 9D A2 8E    ...
 LDY #4                                 ; 8E36: A0 04       ..
 LDA (L00F6),Y                     ; 8E38: B1 F6       ..
 STA L8E8A,X                            ; 8E3A: 9D 8A 8E    ...
 LDY #3                                 ; 8E3D: A0 03       ..
 LDA (L00F6),Y                     ; 8E3F: B1 F6       ..
 AND #&0F                               ; 8E41: 29 0F       ).
 TAY                                    ; 8E43: A8          .
 LDA L8EC1,Y                            ; 8E44: B9 C1 8E    ...
 STA L8E8E,X                            ; 8E47: 9D 8E 8E    ...
 LDY #7                                 ; 8E4A: A0 07       ..
 LDA (L00F6),Y                     ; 8E4C: B1 F6       ..
 TAY                                    ; 8E4E: A8          .
 BMI C8E78                              ; 8E4F: 30 27       0'
 LDA #0                                 ; 8E51: A9 00       ..
 STA L8E9A,X                            ; 8E53: 9D 9A 8E    ...
 STA L8E9E,X                            ; 8E56: 9D 9E 8E    ...
 LDA #7                                 ; 8E59: A9 07       ..
 STA L8E84                              ; 8E5B: 8D 84 8E    ...
 LDA L8EBE,X                            ; 8E5E: BD BE 8E    ...
 TAX                                    ; 8E61: AA          .

.loop_C8E62

 LDA LAC40,Y                            ; 8E62: B9 40 AC    .@.
 STA L8EA6,X                            ; 8E65: 9D A6 8E    ...
 INX                                    ; 8E68: E8          .
 INY                                    ; 8E69: C8          .
 DEC L8E84                              ; 8E6A: CE 84 8E    ...
 BNE loop_C8E62                         ; 8E6D: D0 F3       ..
 LDX L8E83                              ; 8E6F: AE 83 8E    ...
 LDA L8EBE,X                            ; 8E72: BD BE 8E    ...
 STA L8E96,X                            ; 8E75: 9D 96 8E    ...

.C8E78

 LDY #6                                 ; 8E78: A0 06       ..
 LDA (L00F6),Y                     ; 8E7A: B1 F6       ..
 STA L8E86,X                            ; 8E7C: 9D 86 8E    ...
 RTS                                    ; 8E7F: 60          `

\ ******************************************************************************
\
\       Name: L8E80
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E80

 EQUB 0, 0                              ; 8E80: 00 00       ..

\ ******************************************************************************
\
\       Name: L8E82
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E82

 EQUB 0                                 ; 8E82: 00          .

\ ******************************************************************************
\
\       Name: L8E83
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E83

 EQUB 0                                 ; 8E83: 00          .

\ ******************************************************************************
\
\       Name: L8E84
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E84

 EQUB 0                                 ; 8E84: 00          .

\ ******************************************************************************
\
\       Name: L8E85
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E85

 EQUB 0

\ ******************************************************************************
\
\       Name: L8E86
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E86

 EQUB 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8E8A
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E8A

 EQUB 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8E8E
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E8E

 EQUB 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8E92
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E92

 EQUB 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8E96
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E96

 EQUB &FF, &FF, &FF, &FF

\ ******************************************************************************
\
\       Name: L8E9A
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E9A

 EQUB 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8E9E
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E9E

 EQUB 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8EA2
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EA2

 EQUB 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8EA6
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EA6

 EQUB 0

\ ******************************************************************************
\
\       Name: L8EA7
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EA7

 EQUB 0, 0, 0

\ ******************************************************************************
\
\       Name: L8EAA
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EAA

 EQUB 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
 EQUB 0, 0, 0, 0, 0, 0

\ ******************************************************************************
\
\       Name: L8EBB
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EBB

 EQUB &00, &07, &0E

\ ******************************************************************************
\
\       Name: L8EBE
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EBE

 EQUB &00, &07, &0E

\ ******************************************************************************
\
\       Name: L8EC1
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EC1

 EQUB &01, &02
 EQUB &03, &03, &06, &09, &0B, &0C, &0F, &26
 EQUB &4B, &78, &96, &FF, &FF, &FF

\ ******************************************************************************
\
\       Name: HandleSID2
\       Type: Subroutine
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.HandleSID2

 LDX #2                                 ; 8ED1: A2 02       ..

.C8ED3

 LDA L8E86,X                            ; 8ED3: BD 86 8E    ...
 BEQ C8EEE                              ; 8ED6: F0 16       ..
 BMI C8F08                              ; 8ED8: 30 2E       0.
 DEC L8E86,X                            ; 8EDA: DE 86 8E    ...
 BNE C8F08                              ; 8EDD: D0 29       .)
 LDY L8EBB,X                            ; 8EDF: BC BB 8E    ...
 LDA L8EA2,X                            ; 8EE2: BD A2 8E    ...
 STA SID+&04,Y                            ; 8EE5: 99 04 D4    ...
 LDA L8E8E,X                            ; 8EE8: BD 8E 8E    ...
 STA L8E92,X                            ; 8EEB: 9D 92 8E    ...

.C8EEE

 LDA L8E92,X                            ; 8EEE: BD 92 8E    ...
 BEQ C8F08                              ; 8EF1: F0 15       ..
 DEC L8E92,X                            ; 8EF3: DE 92 8E    ...
 BNE C8F08                              ; 8EF6: D0 10       ..
 LDA #&80                               ; 8EF8: A9 80       ..
 STA L8E96,X                            ; 8EFA: 9D 96 8E    ...
 LDY L8EBB,X                            ; 8EFD: BC BB 8E    ...
 LDA #0                                 ; 8F00: A9 00       ..
 STA SID+&06,Y                            ; 8F02: 99 06 D4    ...
 STA SID+&04,Y                            ; 8F05: 99 04 D4    ...

.C8F08

 DEX                                    ; 8F08: CA          .
 BPL C8ED3                              ; 8F09: 10 C8       ..
 RTS                                    ; 8F0B: 60          `

\ ******************************************************************************
\
\       Name: HandleSID1
\       Type: Subroutine
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.HandleSID1

 LDX #2                                 ; 8F0C: A2 02       ..
 STA L8E85                              ; 8F0E: 8D 85 8E    ...

.C8F11

 LDY L8E96,X                            ; 8F11: BC 96 8E    ...
 BMI C8F6D                              ; 8F14: 30 57       0W
 LDA L8EA6,Y                            ; 8F16: B9 A6 8E    ...
 AND L8E85                              ; 8F19: 2D 85 8E    -..
 BEQ C8F6D                              ; 8F1C: F0 4F       .O
 DEC L8E9A,X                            ; 8F1E: DE 9A 8E    ...
 BMI C8F37                              ; 8F21: 30 14       0.
 BNE C8F49                              ; 8F23: D0 24       .$

.C8F25

 LDA L8E9E,X                            ; 8F25: BD 9E 8E    ...
 CLC                                    ; 8F28: 18          .
 ADC #1                                 ; 8F29: 69 01       i.
 CMP #3                                 ; 8F2B: C9 03       ..
 BCC C8F39                              ; 8F2D: 90 0A       ..
 LDY L8E96,X                            ; 8F2F: BC 96 8E    ...
 LDA L8EA6,Y                            ; 8F32: B9 A6 8E    ...
 BMI C8F71                              ; 8F35: 30 3A       0:

.C8F37

 LDA #0                                 ; 8F37: A9 00       ..

.C8F39

 STA L8E9E,X                            ; 8F39: 9D 9E 8E    ...
 CLC                                    ; 8F3C: 18          .
 ADC L8E96,X                            ; 8F3D: 7D 96 8E    }..
 TAY                                    ; 8F40: A8          .
 LDA L8EAA,Y                            ; 8F41: B9 AA 8E    ...
 STA L8E9A,X                            ; 8F44: 9D 9A 8E    ...
 BEQ C8F25                              ; 8F47: F0 DC       ..

.C8F49

 LDA L8E9E,X                            ; 8F49: BD 9E 8E    ...
 CLC                                    ; 8F4C: 18          .
 ADC L8E96,X                            ; 8F4D: 7D 96 8E    }..
 TAY                                    ; 8F50: A8          .
 LDA L8EA7,Y                            ; 8F51: B9 A7 8E    ...
 CLC                                    ; 8F54: 18          .
 ADC L8E8A,X                            ; 8F55: 7D 8A 8E    }..
 STA L8E8A,X                            ; 8F58: 9D 8A 8E    ...
 TAY                                    ; 8F5B: A8          .
 LDA L9033,Y                            ; 8F5C: B9 33 90    .3.
 PHA                                    ; 8F5F: 48          H
 LDA L9133,Y                            ; 8F60: B9 33 91    .3.
 LDY L8EBB,X                            ; 8F63: BC BB 8E    ...
 STA SID+&01,Y                            ; 8F66: 99 01 D4    ...
 PLA                                    ; 8F69: 68          h
 STA SID+&00,Y                            ; 8F6A: 99 00 D4    ...

.C8F6D

 DEX                                    ; 8F6D: CA          .
 BPL C8F11                              ; 8F6E: 10 A1       ..
 RTS                                    ; 8F70: 60          `

.C8F71

 LDA #&80                               ; 8F71: A9 80       ..
 STA L8E96,X                            ; 8F73: 9D 96 8E    ...
 BNE C8F6D                              ; 8F76: D0 F5       ..             ; ALWAYS branch

\ ******************************************************************************
\
\       Name: HandleOSBYTE
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.HandleOSBYTE

 CMP #&81                               ; 8F78: C9 81       ..
 BEQ HandleOSBYTE129                              ; 8F7A: F0 19       ..
 CMP #&15                               ; 8F7C: C9 15       ..
 BEQ HandleOSBYTE21                              ; 8F7E: F0 01       ..
 RTS                                    ; 8F80: 60          `

\ ******************************************************************************
\
\       Name: HandleOSBYTE21
\       Type: Subroutine
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.HandleOSBYTE21

 LDY L8EBB,X                            ; 8F81: BC BB 8E    ...
 LDA #&80                               ; 8F84: A9 80       ..
 STA L8E96,X                            ; 8F86: 9D 96 8E    ...
 STA L8E86,X                            ; 8F89: 9D 86 8E    ...
 LDA #0                                 ; 8F8C: A9 00       ..
 STA SID+&06,Y                            ; 8F8E: 99 06 D4    ...
 STA SID+&04,Y                            ; 8F91: 99 04 D4    ...
 RTS                                    ; 8F94: 60          `

\ ******************************************************************************
\
\       Name: HandleOSBYTE129
\       Type: Subroutine
\   Category: Keyboard
\    Summary: ???
\
\ ******************************************************************************

.HandleOSBYTE129

 JMP sub_C8CF9

\ ******************************************************************************
\
\       Name: IgnoreNMIs
\       Type: Subroutine
\   Category: Setup
\    Summary: ???
\
\ ******************************************************************************

.IgnoreNMIs

 PHA                                    ; 8F98: 48          H
 LDA CIA2+&0D                              ; 8F99: AD 0D DD    ...
 PLA                                    ; 8F9C: 68          h
 RTI                                    ; 8F9D: 40          @

\ ******************************************************************************
\
\       Name: IgnoreIRQs
\       Type: Subroutine
\   Category: Setup
\    Summary: ???
\
\ ******************************************************************************

.IgnoreIRQs

 SEI                                    ; 8F9E: 78          x
 PHA                                    ; 8F9F: 48          H
 CLD                                    ; 8FA0: D8          .
 LDA CIA1+&0D                              ; 8FA1: AD 0D DC    ...
 LDA &DD0D                              ; 8FA4: AD 0D DD    ...
 LDA VIC+&19                              ; 8FA7: AD 19 D0    ...
 BPL C8FB1                              ; 8FAA: 10 05       ..
 LDA #&FF                               ; 8FAC: A9 FF       ..
 STA VIC+&19                              ; 8FAE: 8D 19 D0    ...

.C8FB1

 PLA                                    ; 8FB1: 68          h
 RTI                                    ; 8FB2: 40          @

\ ******************************************************************************
\
\       Name: L8FB3
\       Type: Variable
\   Category: Keyboard
\    Summary: ???
\
\ ******************************************************************************

.L8FB3

 EQUB &7F, &33, &35, &37, &39, &2B, &5C, &31
 EQUB &0D, &57, &52, &59, &49, &50, &2A, &00
 EQUB &00, &41, &44, &47, &4A, &4C, &3B, &00
 EQUB &00, &34, &36, &38, &30, &2D, &1E, &32
 EQUB &00, &5A, &43, &42, &4D, &2E, &10, &20
 EQUB &00, &53, &46, &48, &4B, &3A, &3D, &00
 EQUB &00, &45, &54, &55, &4F, &40, &5E, &51
 EQUB &00, &10, &58, &56, &4E, &2C, &2F, &00
 EQUB &7F, &33, &35, &37, &39, &2B, &5C, &31
 EQUB &0D, &77, &72, &79, &69, &70, &2A, &00
 EQUB &00, &61, &64, &67, &6A, &6C, &3B, &00
 EQUB &00, &34, &36, &38, &30, &2D, &1E, &32
 EQUB &00, &7A, &63, &62, &6D, &2E, &00, &20
 EQUB &00, &73, &66, &68, &6B, &3A, &3D, &00
 EQUB &00, &65, &74, &75, &6F, &40, &5E, &71
 EQUB &00, &00, &78, &76, &6E, &2C, &3F, &00

\ ******************************************************************************
\
\       Name: L9033
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L9033

 EQUB &34, &53, &72, &91, &B1, &D1, &F2, &13
 EQUB &35, &57, &7A, &9E, &C1, &E6, &0B, &30
 EQUB &56, &7C, &A3, &CB, &F3, &1C, &45, &6F
 EQUB &9A, &C5, &F1, &1D, &4A, &78, &A7, &D6
 EQUB &06, &36, &67, &99, &CC, &FF, &33, &68
 EQUB &9E, &D4, &0B, &43, &7C, &B6, &F0, &2C
 EQUB &68, &A5, &E3, &22, &62, &A2, &E4, &27
 EQUB &6A, &AF, &F4, &3B, &83, &CB, &15, &60
 EQUB &AC, &F9, &47, &96, &E6, &38, &8B, &DF
 EQUB &34, &8A, &E2, &3B, &95, &F0, &4D, &AB
 EQUB &0B, &6C, &CE, &32, &98, &FE, &67, &D0
 EQUB &3C, &A8, &17, &87, &F9, &6C, &E1, &58
 EQUB &D0, &4A, &C6, &44, &C3, &45, &C8, &4E
 EQUB &D5, &5E, &E9, &76, &05, &97, &2A, &C0
 EQUB &57, &F1, &8D, &2C, &CD, &70, &15, &BD
 EQUB &67, &14, &C3, &75, &2A, &E1, &9B, &57
 EQUB &16, &D8, &9D, &65, &2F, &FD, &CD, &A1
 EQUB &77, &51, &2E, &0E, &F1, &D8, &C2, &AF
 EQUB &A0, &94, &8C, &88, &87, &8A, &91, &9B
 EQUB &A9, &BC, &D2, &EC, &0B, &2D, &54, &7F
 EQUB &AF, &E3, &1B, &58, &99, &DF, &2A, &7A
 EQUB &CF, &28, &87, &EB, &54, &C2, &35, &AE
 EQUB &2C, &B0, &3A, &C9, &5E, &F9, &9A, &41
 EQUB &EE, &A2, &5B, &1B, &E2, &AF, &83, &5E
 EQUB &40, &29, &19, &10, &0E, &14, &21, &36
 EQUB &53, &77, &A4, &D8, &15, &5B, &A8, &FE
 EQUB &5D, &C5, &36, &B0, &33, &BF, &55, &F4
 EQUB &9E, &51, &0E, &D5, &A7, &83, &6A, &5C
 EQUB &59, &60, &74, &92, &BC, &F2, &34, &82
 EQUB &DC, &43, &B7, &37, &C4, &5F, &07, &BD
 EQUB &80, &51, &31, &1F, &1C, &27, &42, &6C
 EQUB &A5, &EF, &48, &B1, &2B, &B5, &50, &FD

\ ******************************************************************************
\
\       Name: L9133
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L9133

 EQUB &08, &08, &08, &08, &08, &08, &08, &09
 EQUB &09, &09, &09, &09, &09, &09, &0A, &0A
 EQUB &0A, &0A, &0A, &0A, &0A, &0B, &0B, &0B
 EQUB &0B, &0B, &0B, &0C, &0C, &0C, &0C, &0C
 EQUB &0D, &0D, &0D, &0D, &0D, &0D, &0E, &0E
 EQUB &0E, &0E, &0F, &0F, &0F, &0F, &0F, &10
 EQUB &10, &10, &10, &11, &11, &11, &11, &12
 EQUB &12, &12, &12, &13, &13, &13, &14, &14
 EQUB &14, &14, &15, &15, &15, &16, &16, &16
 EQUB &17, &17, &17, &18, &18, &18, &19, &19
 EQUB &1A, &1A, &1A, &1B, &1B, &1B, &1C, &1C
 EQUB &1D, &1D, &1E, &1E, &1E, &1F, &1F, &20
 EQUB &20, &21, &21, &22, &22, &23, &23, &24
 EQUB &24, &25, &25, &26, &27, &27, &28, &28
 EQUB &29, &29, &2A, &2B, &2B, &2C, &2D, &2D
 EQUB &2E, &2F, &2F, &30, &31, &31, &32, &33
 EQUB &34, &34, &35, &36, &37, &37, &38, &39
 EQUB &3A, &3B, &3C, &3D, &3D, &3E, &3F, &40
 EQUB &41, &42, &43, &44, &45, &46, &47, &48
 EQUB &49, &4A, &4B, &4C, &4E, &4F, &50, &51
 EQUB &52, &53, &55, &56, &57, &58, &5A, &5B
 EQUB &5C, &5E, &5F, &60, &62, &63, &65, &66
 EQUB &68, &69, &6B, &6C, &6E, &6F, &71, &73
 EQUB &74, &76, &78, &7A, &7B, &7D, &7F, &81
 EQUB &83, &85, &87, &89, &8B, &8D, &8F, &91
 EQUB &93, &95, &97, &99, &9C, &9E, &A0, &A2
 EQUB &A5, &A7, &AA, &AC, &AF, &B1, &B4, &B6
 EQUB &B9, &BC, &BF, &C1, &C4, &C7, &CA, &CD
 EQUB &D0, &D3, &D6, &D9, &DC, &DF, &E3, &E6
 EQUB &E9, &ED, &F0, &F4, &F7, &FB, &FF, &02
 EQUB &06, &0A, &0E, &12, &16, &1A, &1E, &22
 EQUB &26, &2A, &2F, &33, &38, &3C, &41, &45

 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ These bytes appear to be
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ unused
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ These values are workspace
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ noise and have no meaning
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00

INCLUDE "library/common/main/subroutine/gethypotenuseangle.asm"
INCLUDE "library/common/main/subroutine/getpitchangledelta.asm"
INCLUDE "library/common/main/subroutine/gethypotenuse.asm"
INCLUDE "library/common/main/variable/ystorehypotenuse.asm"
INCLUDE "library/common/main/subroutine/getrandomnumber.asm"
INCLUDE "library/common/main/variable/randomgenerator.asm"
INCLUDE "library/common/main/variable/shiftgenerator.asm"
INCLUDE "library/common/main/subroutine/drawstars.asm"

 LDA #0                 \ This instruction is left over from the BBC Micro's
                        \ DrawBlackDots routine and has no effect

INCLUDE "library/common/main/subroutine/drawrandomdots.asm"
INCLUDE "library/common/main/variable/dotcounter.asm"
INCLUDE "library/common/main/variable/dotcolour.asm"
INCLUDE "library/common/main/variable/pixelbytecolour1.asm"

\ ******************************************************************************
\
\       Name: DrawBlackDots
\       Type: Subroutine
\   Category: Graphics
\    Summary: Draw 27 randomly positioned dots on the screen in colour 1 (black) ???
\
\ ------------------------------------------------------------------------------
\
\ Other entry points:
\
\   DrawBlackDots+2     Draw the number of dots given in A
\
\ ******************************************************************************

.DrawBlackDots

 LDA #27                \ Set dotCounter = 27 so we draw 27 dots on the screen
 STA dotCounter

.C9464

 JSR GetRandomNumber                ; 9464: 20 AE 93     ..
 AND #&0F                               ; 9467: 29 0F       ).
 CLC                                    ; 9469: 18          .
 ADC L94CF                              ; 946A: 6D CF 94    m..
 CMP #&18                               ; 946D: C9 18       ..
 BCC C9473                              ; 946F: 90 02       ..
 SBC #&18                               ; 9471: E9 18       ..

.C9473

 STA L94CF                              ; 9473: 8D CF 94    ...
 CLC                                    ; 9476: 18          .
 ADC L0095                              ; 9477: 65 95       e.
 CMP #&19                               ; 9479: C9 19       ..
 BCC C947F                              ; 947B: 90 02       ..
 SBC #&19                               ; 947D: E9 19       ..

.C947F

 TAX                                    ; 947F: AA          .
 LDA randomGenerator+1                              ; 9480: AD F0 93    ...
 AND #&3F ; '?'                         ; 9483: 29 3F       )?
 CLC                                    ; 9485: 18          .
 ADC L94D0                              ; 9486: 6D D0 94    m..
 BCS C948F                              ; 9489: B0 04       ..
 CMP #&50 ; 'P'                         ; 948B: C9 50       .P
 BCC C9491                              ; 948D: 90 02       ..

.C948F

 SBC #&50 ; 'P'                         ; 948F: E9 50       .P

.C9491

 STA L94D0                              ; 9491: 8D D0 94    ...
 CLC                                    ; 9494: 18          .
 ADC L3A00,X                            ; 9495: 7D 00 3A    }.:
 STA screenAddr                              ; 9498: 85 22       ."
 STA L00A1                              ; 949A: 85 A1       ..
 LDA L3A20,X                            ; 949C: BD 20 3A    . :
 ADC #0                                 ; 949F: 69 00       i.
 STA screenAddr+1                              ; 94A1: 85 23       .#
 CLC                                    ; 94A3: 18          .
 ADC L3A40,X                            ; 94A4: 7D 40 3A    }@:
 STA randomGenerator2                              ; 94A7: 85 A2       ..
 LDA randomGenerator+2                              ; 94A9: AD F1 93    ...
 ASL A                                  ; 94AC: 0A          .
 ROL A                                  ; 94AD: 2A          *
 ROL A                                  ; 94AE: 2A          *
 AND #3                                 ; 94AF: 29 03       ).
 TAX                                    ; 94B1: AA          .
 LDY #&F0                               ; 94B2: A0 F0       ..

.loop_C94B4

 LDA (screenAddr),Y                          ; 94B4: B1 22       ."
 AND clearPixelMask,X                            ; 94B6: 3D 00 95    =..
 ORA pixelByteColour1,X                            ; 94B9: 1D 5B 94    .[.
 STA (screenAddr),Y                          ; 94BC: 91 22       ."
 STA (L00A1),Y                          ; 94BE: 91 A1       ..
 TYA                                    ; 94C0: 98          .
 SEC                                    ; 94C1: 38          8
 SBC #&50 ; 'P'                         ; 94C2: E9 50       .P
 TAY                                    ; 94C4: A8          .
 CPY #&B0                               ; 94C5: C0 B0       ..
 BNE loop_C94B4                         ; 94C7: D0 EB       ..
 DEC dotCounter                              ; 94C9: CE 59 94    .Y.
 BNE C9464                              ; 94CC: D0 96       ..
 RTS                                    ; 94CE: 60          `

\ ******************************************************************************
\
\       Name: L94CF
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L94CF

 EQUB 0

\ ******************************************************************************
\
\       Name: L94D0
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L94D0

 EQUB 0

 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ These values are workspace
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ noise and have no meaning
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &BF, &00, &00

INCLUDE "library/common/main/variable/clearpixelmask.asm"
INCLUDE "library/common/main/variable/setpixelmask.asm"
INCLUDE "library/common/main/subroutine/updateiconsscanner.asm"
INCLUDE "library/common/main/subroutine/drawicon.asm"

\ ******************************************************************************
\
\       Name: screenStrip
\       Type: Variable
\   Category: Graphics
\    Summary: The number of the screen strip we are currently drawing
\
\ ******************************************************************************

.screenStrip

 EQUB 0

\ ******************************************************************************
\
\       Name: screenStripLine
\       Type: Variable
\   Category: Graphics
\    Summary: The raster line of the start of the next screen strip
\
\ ******************************************************************************

.screenStripLine

 EQUB 53                \ Screen strip 1 starts at raster line 53

 EQUB 213               \ Screen strip 2 starts at raster line 213

 EQUB 173               \ Screen strip 3 starts at raster line 173

 EQUB 133               \ Screen strip 4 starts at raster line 133

 EQUB 93                \ Screen strip 0 starts at raster line 93

\ ******************************************************************************
\
\       Name: screenStripAddr
\       Type: Variable
\   Category: Graphics
\    Summary: VIC-II values for setting the addresses of character memory and
\             screen memory for each screen strip
\
\ ******************************************************************************

.screenStripAddr

 EQUB %11111000         \ When drawing screen strip 0, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %100, so set the address of character
                        \     memory to offset &2000 to &27FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &6000 to &67FF)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110110         \ When drawing screen strip 1, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %011, so set the address of character
                        \     memory to offset &1800 to &1FFF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &5800 to &5FFF)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110100         \ When drawing screen strip 2, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %010, so set the address of character
                        \     memory to offset &1000 to &17FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &5000 to &57FF)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110010         \ When drawing screen strip 3, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %001, so set the address of character
                        \     memory to offset &0800 to &0FFF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4800 to &4FFF)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110000         \ When drawing screen strip 4, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %000, so set the address of character
                        \     memory to offset &0000 to &07FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4000 to &47FF)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

\ ******************************************************************************
\
\       Name: L9593
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L9593

 EQUB 2

\ ******************************************************************************
\
\       Name: L9594
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L9594

 EQUB 0, 0

\ ******************************************************************************
\
\       Name: sub_C9596
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C9596

 LDX #0                                 ; 9596: A2 00       ..
 LDA L0095                              ; 9598: A5 95       ..
 ASL A                                  ; 959A: 0A          .
 ASL A                                  ; 959B: 0A          .
 ASL A                                  ; 959C: 0A          .
 EOR #&FF                               ; 959D: 49 FF       I.
 SEC                                    ; 959F: 38          8
 ADC #&FD                               ; 95A0: 69 FD       i.
 JMP C95AE                              ; 95A2: 4C AE 95    L..

.C95A5

 BPL C95A9                              ; 95A5: 10 02       ..
 LDX #4                                 ; 95A7: A2 04       ..

.C95A9

 CLC                                    ; 95A9: 18          .
 ADC #&28 ; '('                         ; 95AA: 69 28       i(
 BCS C95B2                              ; 95AC: B0 04       ..

.C95AE

 CMP #&FB                               ; 95AE: C9 FB       ..
 BCC C95B4                              ; 95B0: 90 02       ..

.C95B2

 SBC #&C8                               ; 95B2: E9 C8       ..

.C95B4

 CMP #&33 ; '3'                         ; 95B4: C9 33       .3
 BCS C95BA                              ; 95B6: B0 02       ..
 ADC #&C8                               ; 95B8: 69 C8       i.

.C95BA

 STA screenStripLine,X                            ; 95BA: 9D 89 95    ...
 CMP #&5B ; '['                         ; 95BD: C9 5B       .[
 BCS C95C4                              ; 95BF: B0 03       ..
 STX L9594                              ; 95C1: 8E 94 95    ...

.C95C4

 DEX                                    ; 95C4: CA          .
 BNE C95A5                              ; 95C5: D0 DE       ..
 LDX L9594                              ; 95C7: AE 94 95    ...
 STX screenStrip                           ; 95CA: 8E 88 95    ...
 LDA screenStripLine,X                            ; 95CD: BD 89 95    ...
 STA VIC+&12                              ; 95D0: 8D 12 D0    ...
 LDA VIC+&11                              ; 95D3: AD 11 D0    ...
 AND #&7F                               ; 95D6: 29 7F       ).
 STA VIC+&11                              ; 95D8: 8D 11 D0    ...
 LDA screenStripAddr,X                            ; 95DB: BD 8E 95    ...
 STA VIC+&18                              ; 95DE: 8D 18 D0    ...
 TXA                                    ; 95E1: 8A          .
 CLC                                    ; 95E2: 18          .
 ADC #2                                 ; 95E3: 69 02       i.
 CMP #5                                 ; 95E5: C9 05       ..
 BCC C95EB                              ; 95E7: 90 02       ..
 SBC #5                                 ; 95E9: E9 05       ..

.C95EB

 STA L9593                              ; 95EB: 8D 93 95    ...
 RTS                                    ; 95EE: 60          `

INCLUDE "library/common/main/subroutine/irqhandler.asm"

\ ******************************************************************************
\
\       Name: L96BA
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L96BA

 EQUB &F8, 8, 8, &F8

\ ******************************************************************************
\
\       Name: L96BE
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.L96BE

 EQUB &FF, 0

\ ******************************************************************************
\
\       Name: sub_C96C0
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C96C0

 LDY lastPanKeyPressed                              ; 96C0: A4 08       ..
 CPY #2                                 ; 96C2: C0 02       ..
 BCS C970C                              ; 96C4: B0 46       .F
 LDA L0094                              ; 96C6: A5 94       ..
 CLC                                    ; 96C8: 18          .
 ADC updateOffsetHi,Y                            ; 96C9: 79 2B 99    y+.
 BPL C96D2                              ; 96CC: 10 04       ..
 LDA #&27 ; '''                         ; 96CE: A9 27       .'
 BNE C96D8                              ; 96D0: D0 06       ..             ; ALWAYS branch

.C96D2

 CMP #&28 ; '('                         ; 96D2: C9 28       .(
 BCC C96D8                              ; 96D4: 90 02       ..
 LDA #0                                 ; 96D6: A9 00       ..

.C96D8

 STA L0094                              ; 96D8: 85 94       ..
 CLC                                    ; 96DA: 18          .
 ADC updateOffsetLo,Y                            ; 96DB: 79 27 99    y'.
 CMP #&28 ; '('                         ; 96DE: C9 28       .(
 BCC C96E4                              ; 96E0: 90 02       ..
 SBC #&28 ; '('                         ; 96E2: E9 28       .(

.C96E4

 STA L0096                              ; 96E4: 85 96       ..
 LDA L0095                              ; 96E6: A5 95       ..
 STA L0097                              ; 96E8: 85 97       ..
 BIT sightsAreVisible                              ; 96EA: 2C 5F 0C    ,_.
 BPL C9709                              ; 96ED: 10 1A       ..
 SEI                                    ; 96EF: 78          x
 LDA VIC+&00                              ; 96F0: AD 00 D0    ...
 CLC                                    ; 96F3: 18          .
 ADC L96BA,Y                            ; 96F4: 79 BA 96    y..
 STA VIC+&00                              ; 96F7: 8D 00 D0    ...
 LDA VIC+&10                              ; 96FA: AD 10 D0    ...
 ADC L96BE,Y                            ; 96FD: 79 BE 96    y..
 STA VIC+&10                              ; 9700: 8D 10 D0    ...
 CLI                                    ; 9703: 58          X
 LDA xSights                              ; 9704: AD C6 0C    ...
 STA xSightsSprite                              ; 9707: 85 9B       ..

.C9709

 JMP C9744                              ; 9709: 4C 44 97    LD.

.C970C

 LDA L0095                              ; 970C: A5 95       ..
 CLC                                    ; 970E: 18          .
 ADC updateOffsetHi,Y                            ; 970F: 79 2B 99    y+.
 BPL C9718                              ; 9712: 10 04       ..
 LDA #&18                               ; 9714: A9 18       ..
 BNE C971E                              ; 9716: D0 06       ..             ; ALWAYS branch

.C9718

 CMP #&19                               ; 9718: C9 19       ..
 BCC C971E                              ; 971A: 90 02       ..
 LDA #0                                 ; 971C: A9 00       ..

.C971E

 STA L0095                              ; 971E: 85 95       ..
 CLC                                    ; 9720: 18          .
 ADC updateOffsetLo,Y                            ; 9721: 79 27 99    y'.
 CMP #&19                               ; 9724: C9 19       ..
 BCC C972A                              ; 9726: 90 02       ..
 SBC #&19                               ; 9728: E9 19       ..

.C972A

 STA L0097                              ; 972A: 85 97       ..
 LDA L0094                              ; 972C: A5 94       ..
 STA L0096                              ; 972E: 85 96       ..
 BIT sightsAreVisible                              ; 9730: 2C 5F 0C    ,_.
 BPL C9744                              ; 9733: 10 0F       ..
 LDA VIC+&01                              ; 9735: AD 01 D0    ...
 CLC                                    ; 9738: 18          .
 ADC L96BA,Y                            ; 9739: 79 BA 96    y..
 STA VIC+&01                              ; 973C: 8D 01 D0    ...
 LDA ySights                              ; 973F: AD C7 0C    ...
 STA ySightsSprite                              ; 9742: 85 9C       ..

.C9744

 DEC scrollCounter                              ; 9744: CE C1 0C    ...
 RTS                                    ; 9747: 60          `

\ ******************************************************************************
\
\       Name: sub_C9748
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C9748

 LDY lastPanKeyPressed                              ; 9748: A4 08       ..

INCLUDE "library/common/main/subroutine/showscreenbuffer.asm"

\ ******************************************************************************
\
\       Name: ShowBufferColumn
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Update the player's scrolling landscape view by copying a 2-pixel
\             wide column from the screen buffer into screen memory
\
\ ******************************************************************************

.ShowBufferColumn

 LDA L0096                              ; 9765: A5 96       .. \???
 ASL A                                  ; 9767: 0A          .
 ASL A                                  ; 9768: 0A          .
 ASL A                                  ; 9769: 0A          .
 STA L0092                              ; 976A: 85 92       ..
 LDA #0                                 ; 976C: A9 00       ..
 ROL A                                  ; 976E: 2A          *
 STA L0093                              ; 976F: 85 93       ..
 LDX L0097                              ; 9771: A6 97       ..
 LDA #&18                               ; 9773: A9 18       ..
 STA L0098                              ; 9775: 85 98       ..

.C9777

 LDA L3A00,X                            ; 9777: BD 00 3A    ..:
 CLC                                    ; 977A: 18          .
 ADC L0092                              ; 977B: 65 92       e.
 STA toAddr                              ; 977D: 85 64       .d
 LDA L3A20,X                            ; 977F: BD 20 3A    . :
 ADC L0093                              ; 9782: 65 93       e.
 STA toAddr+1                              ; 9784: 85 65       .e
 JSR ShowBufferBlock                          ; 9786: 20 A2 98     ..
 LDA L3A40,X                            ; 9789: BD 40 3A    .@:
 BEQ C979E                              ; 978C: F0 10       ..
 CLC                                    ; 978E: 18          .
 ADC toAddr+1                              ; 978F: 65 65       ee
 STA toAddr+1                              ; 9791: 85 65       .e
 JSR ShowBufferBlock                          ; 9793: 20 A2 98     ..
 LDA toAddr+1                              ; 9796: A5 65       .e
 SEC                                    ; 9798: 38          8
 SBC L3A40,X                            ; 9799: FD 40 3A    .@:
 STA toAddr+1                              ; 979C: 85 65       .e

.C979E

 LDA fromAddr                              ; 979E: A5 62       .b
 CLC                                    ; 97A0: 18          .
 ADC #&40 ; '@'                         ; 97A1: 69 40       i@
 STA fromAddr                              ; 97A3: 85 62       .b
 LDA fromAddr+1                              ; 97A5: A5 63       .c
 ADC #1                                 ; 97A7: 69 01       i.
 STA fromAddr+1                              ; 97A9: 85 63       .c
 INX                                    ; 97AB: E8          .
 CPX #&19                               ; 97AC: E0 19       ..
 BCC C97B2                              ; 97AE: 90 02       ..
 LDX #0                                 ; 97B0: A2 00       ..

.C97B2

 DEC L0098                              ; 97B2: C6 98       ..
 BNE C9777                              ; 97B4: D0 C1       ..
 RTS                                    ; 97B6: 60          `

\ ******************************************************************************
\
\       Name: ShowBufferRow
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Update the player's scrolling landscape view by copying an 8-pixel
\             high character row from the screen buffer into screen memory
\
\ ******************************************************************************

.ShowBufferRow

 LDA L0096                              ; 97B7: A5 96       ..
 ASL A                                  ; 97B9: 0A          .
 ASL A                                  ; 97BA: 0A          .
 ASL A                                  ; 97BB: 0A          .
 STA L0092                              ; 97BC: 85 92       ..
 LDA #0                                 ; 97BE: A9 00       ..
 ROL A                                  ; 97C0: 2A          *
 STA L0093                              ; 97C1: 85 93       ..
 LDX L0097                              ; 97C3: A6 97       ..
 LDY #0                                 ; 97C5: A0 00       ..
 LDA L3A00,X                            ; 97C7: BD 00 3A    ..:
 CLC                                    ; 97CA: 18          .
 ADC L0092                              ; 97CB: 65 92       e.
 STA toAddr                              ; 97CD: 85 64       .d
 LDA L3A20,X                            ; 97CF: BD 20 3A    . :
 ADC L0093                              ; 97D2: 65 93       e.
 STA toAddr+1                              ; 97D4: 85 65       .e
 LDA L3A40,X                            ; 97D6: BD 40 3A    .@:
 BNE C97F9                              ; 97D9: D0 1E       ..
 LDA #&28 ; '('                         ; 97DB: A9 28       .(
 SEC                                    ; 97DD: 38          8
 SBC L0096                              ; 97DE: E5 96       ..
 TAX                                    ; 97E0: AA          .
 JSR sub_C9870                              ; 97E1: 20 70 98     p.
 LDX L0096                              ; 97E4: A6 96       ..
 BEQ return_40                          ; 97E6: F0 10       ..
 LDA toAddr                              ; 97E8: A5 64       .d
 SEC                                    ; 97EA: 38          8
 SBC #&40 ; '@'                         ; 97EB: E9 40       .@
 STA toAddr                              ; 97ED: 85 64       .d
 LDA toAddr+1                              ; 97EF: A5 65       .e
 SBC #1                                 ; 97F1: E9 01       ..
 STA toAddr+1                              ; 97F3: 85 65       .e
 JSR sub_C9870                              ; 97F5: 20 70 98     p.

.return_40

 RTS                                    ; 97F8: 60          `

.C97F9

 STA L982B                              ; 97F9: 8D 2B 98    .+.
 CLC                                    ; 97FC: 18          .
 ADC toAddr+1                              ; 97FD: 65 65       ee
 STA L009A                              ; 97FF: 85 9A       ..
 LDA toAddr                              ; 9801: A5 64       .d
 STA L0099                              ; 9803: 85 99       ..
 LDA #&28 ; '('                         ; 9805: A9 28       .(
 SEC                                    ; 9807: 38          8
 SBC L0096                              ; 9808: E5 96       ..
 TAX                                    ; 980A: AA          .
 JSR sub_C982C                              ; 980B: 20 2C 98     ,.
 LDX L0096                              ; 980E: A6 96       ..
 BEQ return_41                          ; 9810: F0 18       ..
 LDA toAddr                              ; 9812: A5 64       .d
 SEC                                    ; 9814: 38          8
 SBC #&40 ; '@'                         ; 9815: E9 40       .@
 STA toAddr                              ; 9817: 85 64       .d
 STA L0099                              ; 9819: 85 99       ..
 LDA toAddr+1                              ; 981B: A5 65       .e
 SBC #1                                 ; 981D: E9 01       ..
 STA toAddr+1                              ; 981F: 85 65       .e
 CLC                                    ; 9821: 18          .
 ADC L982B                              ; 9822: 6D 2B 98    m+.
 STA L009A                              ; 9825: 85 9A       ..
 JSR sub_C982C                              ; 9827: 20 2C 98     ,.

.return_41

 RTS                                    ; 982A: 60          `

\ ******************************************************************************
\
\       Name: L982B
\       Type: Variable
\   Category: Screen buffer
\    Summary: ???
\
\ ******************************************************************************

.L982B

 EQUB 0                                 ; 982B: 00          .

\ ******************************************************************************
\
\       Name: sub_C982C
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: ???
\
\ ******************************************************************************

.sub_C982C

 LDA (fromAddr),Y                          ; 982C: B1 62       .b
 STA (toAddr),Y                          ; 982E: 91 64       .d
 STA (L0099),Y                          ; 9830: 91 99       ..
 INY                                    ; 9832: C8          .
 LDA (fromAddr),Y                          ; 9833: B1 62       .b
 STA (toAddr),Y                          ; 9835: 91 64       .d
 STA (L0099),Y                          ; 9837: 91 99       ..
 INY                                    ; 9839: C8          .
 LDA (fromAddr),Y                          ; 983A: B1 62       .b
 STA (toAddr),Y                          ; 983C: 91 64       .d
 STA (L0099),Y                          ; 983E: 91 99       ..
 INY                                    ; 9840: C8          .
 LDA (fromAddr),Y                          ; 9841: B1 62       .b
 STA (toAddr),Y                          ; 9843: 91 64       .d
 STA (L0099),Y                          ; 9845: 91 99       ..
 INY                                    ; 9847: C8          .
 LDA (fromAddr),Y                          ; 9848: B1 62       .b
 STA (toAddr),Y                          ; 984A: 91 64       .d
 STA (L0099),Y                          ; 984C: 91 99       ..
 INY                                    ; 984E: C8          .
 LDA (fromAddr),Y                          ; 984F: B1 62       .b
 STA (toAddr),Y                          ; 9851: 91 64       .d
 STA (L0099),Y                          ; 9853: 91 99       ..
 INY                                    ; 9855: C8          .
 LDA (fromAddr),Y                          ; 9856: B1 62       .b
 STA (toAddr),Y                          ; 9858: 91 64       .d
 STA (L0099),Y                          ; 985A: 91 99       ..
 INY                                    ; 985C: C8          .
 LDA (fromAddr),Y                          ; 985D: B1 62       .b
 STA (toAddr),Y                          ; 985F: 91 64       .d
 STA (L0099),Y                          ; 9861: 91 99       ..
 INY                                    ; 9863: C8          .
 BNE C986C                              ; 9864: D0 06       ..
 INC fromAddr+1                              ; 9866: E6 63       .c
 INC toAddr+1                              ; 9868: E6 65       .e
 INC L009A                              ; 986A: E6 9A       ..

.C986C

 DEX                                    ; 986C: CA          .
 BNE sub_C982C                              ; 986D: D0 BD       ..
 RTS                                    ; 986F: 60          `

\ ******************************************************************************
\
\       Name: sub_C9870
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: ???
\
\ ******************************************************************************

.sub_C9870

 LDA (fromAddr),Y                          ; 9870: B1 62       .b
 STA (toAddr),Y                          ; 9872: 91 64       .d
 INY                                    ; 9874: C8          .
 LDA (fromAddr),Y                          ; 9875: B1 62       .b
 STA (toAddr),Y                          ; 9877: 91 64       .d
 INY                                    ; 9879: C8          .
 LDA (fromAddr),Y                          ; 987A: B1 62       .b
 STA (toAddr),Y                          ; 987C: 91 64       .d
 INY                                    ; 987E: C8          .
 LDA (fromAddr),Y                          ; 987F: B1 62       .b
 STA (toAddr),Y                          ; 9881: 91 64       .d
 INY                                    ; 9883: C8          .
 LDA (fromAddr),Y                          ; 9884: B1 62       .b
 STA (toAddr),Y                          ; 9886: 91 64       .d
 INY                                    ; 9888: C8          .
 LDA (fromAddr),Y                          ; 9889: B1 62       .b
 STA (toAddr),Y                          ; 988B: 91 64       .d
 INY                                    ; 988D: C8          .
 LDA (fromAddr),Y                          ; 988E: B1 62       .b
 STA (toAddr),Y                          ; 9890: 91 64       .d
 INY                                    ; 9892: C8          .
 LDA (fromAddr),Y                          ; 9893: B1 62       .b
 STA (toAddr),Y                          ; 9895: 91 64       .d
 INY                                    ; 9897: C8          .
 BNE C989E                              ; 9898: D0 04       ..
 INC fromAddr+1                              ; 989A: E6 63       .c
 INC toAddr+1                              ; 989C: E6 65       .e

.C989E

 DEX                                    ; 989E: CA          .
 BNE sub_C9870                              ; 989F: D0 CF       ..
 RTS                                    ; 98A1: 60          `

INCLUDE "library/common/main/subroutine/showbufferblock.asm"

\ ******************************************************************************
\
\       Name: sub_C98CC
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C98CC

\ Is this ever called?

 LDA #0                                 ; 98CC: A9 00       ..
 STA L0096                              ; 98CE: 85 96       ..
 STA L0097                              ; 98D0: 85 97       ..
 STA L0094                              ; 98D2: 85 94       ..
 STA L0095                              ; 98D4: 85 95       ..
 JSR sub_C9596                          ; 98D6: 20 96 95     ..
 LDA #6                                 ; 98D9: A9 06       ..
 STA VIC+&27                              ; 98DB: 8D 27 D0    .'.
 STA VIC+&25                              ; 98DE: 8D 25 D0    .%.
 JSR InitialiseSights                          ; 98E1: 20 4C 13     L.
 JSR DrawSights                              ; 98E4: 20 F6 99     ..

.loop_C98E7

 LDA #&19                               ; 98E7: A9 19       ..
 CLC                                    ; 98E9: 18          .
 ADC L0097                              ; 98EA: 65 97       e.
 TAX                                    ; 98EC: AA          .
 LDA screenRowAddrLo,X                            ; 98ED: BD 83 3D    ..=
 STA fromAddr                              ; 98F0: 85 62       .b
 LDA screenRowAddrHi,X                            ; 98F2: BD B5 3D    ..=
 STA fromAddr+1                              ; 98F5: 85 63       .c
 JSR ShowBufferRow                              ; 98F7: 20 B7 97     ..
 INC L0097                              ; 98FA: E6 97       ..
 LDX L0097                              ; 98FC: A6 97       ..
 CPX #&19                               ; 98FE: E0 19       ..
 BNE loop_C98E7                         ; 9900: D0 E5       ..
 LDX #&4F ; 'O'                         ; 9902: A2 4F       .O

.loop_C9904

 LDA iconData,X                            ; 9904: BD B0 AB    ...
 STA L4780,X                            ; 9907: 9D 80 47    ..G
 STA L4F80,X                            ; 990A: 9D 80 4F    ..O
 STA L5780,X                            ; 990D: 9D 80 57    ..W
 STA L5F80,X                            ; 9910: 9D 80 5F    .._
 STA L6780,X                            ; 9913: 9D 80 67    ..g
 DEX                                    ; 9916: CA          .
 BPL loop_C9904                         ; 9917: 10 EB       ..
 JSR RemoveSights                          ; 9919: 20 56 9A     V.
 LDA #1                                 ; 991C: A9 01       ..
 STA VIC+&27                              ; 991E: 8D 27 D0    .'.
 LDA #0                                 ; 9921: A9 00       ..
 STA VIC+&25                              ; 9923: 8D 25 D0    .%.
 RTS                                    ; 9926: 60          `

INCLUDE "library/common/main/variable/updateoffsetlo.asm"
INCLUDE "library/common/main/variable/updateoffsethi.asm"
INCLUDE "library/common/main/variable/scrollscreenlo.asm"
INCLUDE "library/common/main/variable/scrollscreenhi.asm"
INCLUDE "library/common/main/variable/screenbufferhi.asm"
INCLUDE "library/common/main/variable/screenbufferlo.asm"
INCLUDE "library/common/main/variable/panangletoupdate.asm"
INCLUDE "library/common/main/subroutine/startscrollingview.asm"
INCLUDE "library/common/main/subroutine/setbufferaddress.asm"
INCLUDE "library/common/main/subroutine/userowbuffer.asm"
INCLUDE "library/common/main/variable/buffermaxpitch.asm"
INCLUDE "library/common/main/variable/bufferminpitch.asm"
INCLUDE "library/common/main/subroutine/usecolumnbuffer.asm"
INCLUDE "library/common/main/subroutine/setcolumnbuffermax.asm"
INCLUDE "library/common/main/subroutine/movesights.asm"
INCLUDE "library/common/main/subroutine/movesightssideways.asm"
INCLUDE "library/common/main/subroutine/movesightsupdown.asm"

\ ******************************************************************************
\
\       Name: DrawSights
\       Type: Subroutine
\   Category: Sights
\    Summary: Draw the sights on the screen
\
\ ******************************************************************************

.DrawSights

 LDA doNotDrawSights                              ; 99F6: AD D7 0C    ...
 BMI return_43                          ; 99F9: 30 34       04
 LDA #&F9                               ; 99FB: A9 F9       ..
 SEC                                    ; 99FD: 38          8
 SBC ySightsSprite                              ; 99FE: E5 9C       ..
 STA VIC+&01                              ; 9A00: 8D 01 D0    ...
 LDA #0                                 ; 9A03: A9 00       ..
 STA L9A30                              ; 9A05: 8D 30 9A    .0.
 LDA xSightsSprite                              ; 9A08: A5 9B       ..
 ASL A                                  ; 9A0A: 0A          .
 ROL L9A30                              ; 9A0B: 2E 30 9A    .0.
 CLC                                    ; 9A0E: 18          .
 ADC #&0E                               ; 9A0F: 69 0E       i.
 STA VIC+&00                              ; 9A11: 8D 00 D0    ...
 LDA L9A30                              ; 9A14: AD 30 9A    .0.
 ADC #0                                 ; 9A17: 69 00       i.
 STA L9A30                              ; 9A19: 8D 30 9A    .0.
 LDA VIC+&10                              ; 9A1C: AD 10 D0    ...
 AND #&FE                               ; 9A1F: 29 FE       ).
 ORA L9A30                              ; 9A21: 0D 30 9A    .0.
 STA VIC+&10                              ; 9A24: 8D 10 D0    ...
 LDA VIC+&15                              ; 9A27: AD 15 D0    ...
 ORA #1                                 ; 9A2A: 09 01       ..
 STA VIC+&15                              ; 9A2C: 8D 15 D0    ...

.return_43

 RTS                                    ; 9A2F: 60          `

\ ******************************************************************************
\
\       Name: L9A30
\       Type: Variable
\   Category: Sights
\    Summary: ???
\
\ ******************************************************************************

.L9A30

 EQUB 0

 EQUB &3F, &CF, &F3, &FC, &40, &10, &04, &01    \ These bytes appear to be
 EQUB &80, &20, &08, &02, &00, &00, &00, &FB    \ unused
 EQUB &02, &02, &02, &02, &02, &FB, &00, &00    \
 EQUB &00, &02, &02, &01, &00, &00, &00, &00    \ These values are workspace
 EQUB &00, &01, &02, &02, &80                   \ noise and have no meaning

\ ******************************************************************************
\
\       Name: RemoveSights
\       Type: Subroutine
\   Category: Sights
\    Summary: Remove the sights from the screen
\
\ ******************************************************************************

.RemoveSights

 LDA VIC+&15                              ; 9A56: AD 15 D0    ...
 AND #&FE                               ; 9A59: 29 FE       ).
 STA VIC+&15                              ; 9A5B: 8D 15 D0    ...
 RTS                                    ; 9A5E: 60          `

INCLUDE "library/common/main/variable/sightsmoveaddrlo.asm"
INCLUDE "library/common/main/variable/sightsmoveaddrhi.asm"

\ ******************************************************************************
\
\       Name: SetScreenMode
\       Type: Subroutine
\   Category: Graphics
\    Summary: ???
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The screen mode to switch to:
\
\                         * Bit 7 clear = multicolour bitmap mode with the
\                                         bitmap at &E000 to &FFFF and colour
\                                         data at &CC00 to &CFFF
\
\                         * Bit 7 set = multicolour text mode with character
\                                       memory at &4000 to &47FF and screen
\                                       memory at &7C00 to &7FFF
\
\ ******************************************************************************

.SetScreenMode

 STA screenMode         \ Store the new screen mode in screenMode

 TAX                    \ If bit 7 of the screen mode is set then jump to mode1
 BMI mode1              \ to switch to multicolour text mode

                        \ If we get here then we switch to multicolour bitmap
                        \ mode

 SEI                    \ Disable interrupts while we configure the VIC-II and
                        \ CIA chips

 LDA CIA2+&02           \ Set bits 0-1 of CIA2 port A to the output direction
 ORA #%00000011         \ so we can write to the VIC-II bank selector, which is
 STA CIA2+&02           \ mapped here (0 means input, 1 means output)

 LDA CIA2+&00           \ Set bits 0-1 of CIA2 port A to configure the VIC-II to
 AND #%11111100         \ use bank 1 (&C000 to &FFFF)
 STA CIA2+&00

 LDA #%00111011         \ Set VIC register &11 to configure the screen control
 STA VIC+&11            \ register as follows:
                        \
                        \   * Bits 0-2 = vertical raster scroll of 3
                        \
                        \   * Bit 3 set = screen height of 25 rows
                        \
                        \   * Bit 4 set = enable screen
                        \
                        \   * Bit 5 set = bitmap mode
                        \
                        \   * Bit 6 clear = extended background mode off
                        \
                        \   * Bit 7 = bit 9 of raster line for interrupt

 LDA #%00111000         \ Set VIC register &18 to set the following:
 STA VIC+&18            \
                        \   * Bits 1-3 = %100, so set the address of the screen
                        \     bitmap to offset &2000 to &3FFF within the VIC-II
                        \     bank at &C000 (so the bitmap is at &E000 to &FFFF)
                        \
                        \   * Bits 4-7 = %0011, so set the address of screen
                        \     memory to offset &0C00 to &0FFF within the VIC-II
                        \     bank at &C000 (so the screen's colour data is at
                        \     &CC00 to &CFFF)

 CLI                    \ Enable interrupts again

 LDA COLOUR_RAM         \ ???
 AND #7
 JSR SetColourRAM

 LDA #100               \ Set VIC register &12 to 100, so along with bit 7 of
 STA VIC+&12            \ VIC register &11, this sets the raster interrupt to be
                        \ generated when the raster reaches line 100

 RTS                    \ Return from the subroutine

.mode1

                        \ If we get here then we switch to multicolour text mode

 SEI                    \ Disable interrupts while we configure the VIC-II and
                        \ CIA chips

 LDA CIA2+&02           \ Set bits 0-1 of CIA2 port A to the output direction
 ORA #%00000011         \ so we can write to the VIC-II bank selector, which is
 STA CIA2+&02           \ mapped here (0 means input, 1 means output)

 LDA CIA2+&00           \ Set bits 0-1 of CIA2 port A to configure the VIC-II to
 AND #%11111100         \ use bank 1 (&4000 to &7FFF)
 ORA #%00000010         \
 STA CIA2+&00           \ The bank number is inverted, so setting bits 0-1 to
                        \ %10 actually sets bank %01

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

 LDA #%11110000         \ Set VIC register &18 to set the following:
 STA VIC+&18            \
                        \   * Bits 1-3 = %000, so set the address of character
                        \     memory to offset &0000 to &07FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4000 to &47FF)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 CLI                    \ Enable interrupts again

 LDA COLOUR_RAM         \ ???
 ORA #8
 JSR SetColourRAM
 LDA #5
 STA VIC+&26

                        \ Fall into sub_C9AC6 to ???

\ ******************************************************************************
\
\       Name: sub_C9AC6
\       Type: Subroutine
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_C9AC6

 LDA #4                                 ; 9AC6: A9 04       ..
 STA T                              ; 9AC8: 85 74       .t
 LDA #0                                 ; 9ACA: A9 00       ..
 STA P                              ; 9ACC: 85 70       .p
 LDA #&7C ; '|'                         ; 9ACE: A9 7C       .|
 STA Q                              ; 9AD0: 85 71       .q

.loop_C9AD2

 LDY #0                                 ; 9AD2: A0 00       ..

.loop_C9AD4

 TYA                                    ; 9AD4: 98          .
 STA (P),Y                          ; 9AD5: 91 70       .p
 INY                                    ; 9AD7: C8          .
 CPY #&F0                               ; 9AD8: C0 F0       ..
 BNE loop_C9AD4                         ; 9ADA: D0 F8       ..
 LDA P                              ; 9ADC: A5 70       .p
 CLC                                    ; 9ADE: 18          .
 ADC #&F0                               ; 9ADF: 69 F0       i.
 STA P                              ; 9AE1: 85 70       .p
 LDA Q                              ; 9AE3: A5 71       .q
 ADC #0                                 ; 9AE5: 69 00       i.
 STA Q                              ; 9AE7: 85 71       .q
 DEC T                              ; 9AE9: C6 74       .t
 BNE loop_C9AD2                         ; 9AEB: D0 E5       ..
 LDX #&28 ; '('                         ; 9AED: A2 28       .(

.loop_C9AEF

 TXA                                    ; 9AEF: 8A          .
 STA L7F98,X                            ; 9AF0: 9D 98 7F    ...
 INX                                    ; 9AF3: E8          .
 CPX #&50 ; 'P'                         ; 9AF4: E0 50       .P
 BNE loop_C9AEF                         ; 9AF6: D0 F7       ..
 LDA #0                                 ; 9AF8: A9 00       ..
 STA L7FE8                              ; 9AFA: 8D E8 7F    ...
 RTS                                    ; 9AFD: 60          `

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

\ ******************************************************************************
\
\       Name: screenMode
\       Type: Variable
\   Category: Graphics
\    Summary: The current screen mode (multicolour text or multicolour bitmap)
\
\ ******************************************************************************

.screenMode

 EQUB 0                 \ The current screen mode
                        \
                        \  * Bit 7 clear = multicolour bitmap mode with the
                        \                  bitmap at &E000 to &FFFF and colour
                        \                  data at &CC00 to &CFFF
                        \
                        \  * Bit 7 set = multicolour text mode with character
                        \                memory at &4000 to &47FF and screen
                        \                memory at &7C00 to &7FFF




 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ These bytes appear to be
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ unused
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ These values are workspace
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ noise and have no meaning
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &40, &FF, &FF, &B3
 EQUB &90, &B2, &00, &13, &53, &74, &72, &69
 EQUB &6E, &67, &20, &74, &6F, &6F, &20, &6C
 EQUB &6F, &6E, &67, &00, &20, &B2, &BD, &20
 EQUB &20, &9E, &A8, &D0, &6A, &18, &86, &37
 EQUB &A0, &00, &B1, &04, &65, &36, &B0, &DA
 EQUB &AA, &48, &A4, &36, &B9, &FF, &05, &9D
 EQUB &FF, &05, &CA, &88, &D0, &F6, &20, &CB
 EQUB &BD, &68, &85, &36, &A6, &37, &98, &F0
 EQUB &03, &20, &D1, &9D, &E0, &2B, &F0, &05
 EQUB &E0, &2D, &F0, &68, &60, &A8, &F0, &C4
 EQUB &30, &38, &20, &CE, &9D, &A8, &F0, &2F
 EQUB &30, &4C, &A0, &00, &18, &B1, &04, &65
 EQUB &2A, &85, &2A, &C8, &B1, &04, &65, &2B
 EQUB &85, &2B, &C8, &B1, &04, &65, &2C, &85
 EQUB &2C, &C8, &B1, &04, &65, &2D, &85, &2D
 EQUB &18, &A5, &04, &69, &04, &85, &04, &A9
 EQUB &40, &90, &C1, &E6, &05, &B0, &BD, &4C
 EQUB &0E, &8C, &20, &51, &BD, &20, &D1, &9D
 EQUB &A8, &F0, &F4, &86, &27, &30, &03, &20
 EQUB &BE, &A2, &20, &7E, &BD, &20, &00

INCLUDE "library/common/main/variable/objpointrange.asm"
INCLUDE "library/common/main/variable/objpolygonrange.asm"
INCLUDE "library/common/main/variable/objpolygonphases.asm"

 EQUB &00               \ This byte appears to be unused

INCLUDE "library/common/main/variable/sightsbyteaddrlo.asm"
INCLUDE "library/common/main/variable/objmeanie.asm"
INCLUDE "library/common/main/variable/enemyyawstep.asm"

 EQUB &30, &DF, &A5, &2D, &C5, &2C, &D0, &D6    \ These bytes appear to be
 EQUB &A8, &F0, &04, &C9, &FF, &D0, &CF, &45    \ unused
 EQUB &2B, &30, &CB, &20, &1D, &9E, &86, &27    \
 EQUB &A8, &F0, &DF, &30, &B5, &A5, &2D, &C5    \ These values are workspace
 EQUB &2C, &D0, &AC, &A8, &F0, &04, &C9, &FF    \ noise and have no meaning
 EQUB &D0, &A5, &45, &2B, &30, &A1, &A5, &2D
 EQUB &48, &20, &71, &AD, &A2, &39, &20, &44
 EQUB &BE, &20, &EA, &BD, &68, &45, &2D, &85
 EQUB &37, &20, &71, &AD, &A0, &00, &A2, &00
 EQUB &84, &3F, &84, &40, &46, &3A, &66, &39
 EQUB &90, &15, &18, &98, &65, &2A, &A8, &8A
 EQUB &65, &2B, &AA, &A5, &3F, &65, &2C, &85
 EQUB &3F, &A5, &40, &65, &2D, &85, &40, &06
 EQUB &2A, &26, &2B, &26, &2C, &26, &2D, &A5
 EQUB &39, &05, &3A, &D0, &D7, &84, &3D, &86
 EQUB &3E, &A5, &37, &08, &A2, &3D, &20, &56
 EQUB &AF, &28, &10, &03, &20, &93, &AD, &A6
 EQUB &27, &4C, &D4, &9D, &4C, &3C, &9D, &20
 EQUB &94, &BD, &20, &20, &9E, &E0, &2A, &F0
 EQUB &F3, &E0, &2F, &F0, &09, &E0, &83, &F0
 EQUB &21

INCLUDE "library/common/main/variable/objpointyaw.asm"

 EQUB &A7, &20, &56, &A6, &A9, &FF, &D0, &9B    \ These bytes appear to be
 EQUB &20, &81, &A3, &20, &99, &A6, &D0, &DC    \ unused
 EQUB &98, &10, &03, &20, &E4, &A3, &A2, &00    \
 EQUB &A0, &00, &B9, &2A, &00, &48, &29, &0F    \ These values are workspace
 EQUB &95, &3F, &68, &4A, &4A, &4A, &4A, &E8    \ noise and have no meaning
 EQUB &95, &3F, &E8, &C8, &C0, &04, &D0, &EA
 EQUB &CA, &F0, &04, &B5, &3F, &F0, &F9, &B5
 EQUB &3F, &C9, &0A, &90, &02, &69, &06, &69
 EQUB &30, &20, &66, &A0, &CA, &10, &F0, &60
 EQUB &10, &07, &A9, &2D, &85, &2E, &20, &66
 EQUB &A0, &A5, &30, &C9, &81, &B0, &4E, &20
 EQUB &F4, &A1, &C6, &49, &4C, &D1, &9E, &AE
 EQUB &02, &04, &E0, &03, &90, &02, &A2, &00
 EQUB &86, &37, &AD, &01, &04, &F0, &06, &C9
 EQUB &0A, &B0, &06, &90, &06, &E0, &02, &F0
 EQUB &02, &A9, &0A, &85, &38, &85, &4E, &A9
 EQUB &00, &85, &36, &85, &49, &24, &15, &30
 EQUB &87, &98, &30, &03, &20, &BE, &A2, &20
 EQUB &DA, &A1, &D0, &B4, &A5, &37, &D0, &05
 EQUB &A9, &30, &4C, &66, &A0, &4C, &9C, &9F

INCLUDE "library/common/main/variable/objpointheight.asm"

 EQUB &98, &D0, &23, &A5, &37, &C9, &02, &F0    \ These bytes appear to be
 EQUB &06, &A9, &01, &C0, &FF, &D0, &17, &A9    \ unused
 EQUB &30, &20, &66, &A0, &A9, &2E, &20, &66    \
 EQUB &A0, &A9, &30, &E6, &49, &F0, &05, &20    \ These values are workspace
 EQUB &66, &A0, &D0, &F7, &A9, &80, &85, &4E    \ noise and have no meaning
 EQUB &20, &40, &A0, &C6, &4E, &D0, &05, &A9
 EQUB &2E, &20, &66, &A0, &C6, &38, &D0, &F0
 EQUB &A4, &37, &88, &F0, &18, &88, &F0, &11
 EQUB &A4, &36, &88, &B9, &00, &06, &C9, &30
 EQUB &F0, &F8, &C9, &2E, &F0, &01, &C8, &84
 EQUB &36, &A5, &49, &F0, &2A, &A9, &45, &20
 EQUB &66, &A0, &A5, &49, &10, &0A, &A9, &2D
 EQUB &20, &66, &A0, &38, &A9, &00, &E5, &49
 EQUB &20, &52, &A0, &A5, &37, &F0, &10, &A9
 EQUB &20, &A4, &49, &30, &03, &20, &66, &A0
 EQUB &E0, &00, &D0, &03, &4C, &66, &A0, &60
 EQUB &A5, &31, &4A, &4A, &4A, &4A, &20, &64
 EQUB &A0, &A5, &31, &29, &0F, &85, &31, &4C
 EQUB &97, &A1, &A2, &FF, &38, &E8, &E9, &0A
 EQUB &B0, &FB, &69, &0A, &48, &8A, &F0, &03

INCLUDE "library/common/main/variable/objpointdistance.asm"

 EQUB &03, &A3, &A5, &49, &30, &0B, &F0, &10    \ These bytes appear to be
 EQUB &20, &F4, &A1, &C6, &49, &D0, &F9, &F0    \ unused
 EQUB &07, &20, &4D, &A2, &E6, &49, &D0, &F9    \
 EQUB &20, &5C, &A6, &38, &A9, &FF, &60, &A5    \ These values are workspace
 EQUB &32, &85, &2D, &29, &80, &05, &31, &D0    \ noise and have no meaning
 EQUB &CC, &A5, &35, &85, &2A, &A5, &34, &85
 EQUB &2B, &A5, &33, &85, &2C, &A9, &40, &38
 EQUB &60, &20, &4B, &A1, &49, &FF, &38, &60
 EQUB &C8, &B1, &19, &C9, &2D, &F0, &F2, &C9
 EQUB &2B, &D0, &03, &C8, &B1, &19, &C9, &3A
 EQUB &B0, &22, &E9, &2F, &90, &1E, &85, &4A
 EQUB &C8, &B1, &19, &C9, &3A, &B0, &11, &E9
 EQUB &2F, &90, &0D, &C8, &85, &43, &A5, &4A
 EQUB &0A, &0A, &65, &4A, &0A, &65, &43, &60
 EQUB &A5, &4A, &18, &60, &A9, &00, &18, &60
 EQUB &A5, &35, &65, &42, &85, &35, &A5, &34
 EQUB &65, &41, &85, &34, &A5, &33, &65, &40
 EQUB &85, &33, &A5, &32, &65, &3F, &85, &32
 EQUB &A5, &31, &65, &3E, &85, &31, &60, &48
 EQUB &A6, &34, &A5, &31, &48, &A5, &32, &48

INCLUDE "library/common/main/variable/objpolygondata.asm"

 EQUB &1E, &A2, &46, &3E, &66, &3F, &66, &40    \ These bytes appear to be
 EQUB &66, &41, &66, &42, &60, &38, &A5, &30    \ unused
 EQUB &E9, &04, &85, &30, &B0, &02, &C6, &2F    \
 EQUB &20, &3F, &A2, &20, &08, &A2, &20, &3F    \ These values are workspace
 EQUB &A2, &20, &42, &A2, &20, &42, &A2, &20    \ noise and have no meaning
 EQUB &42, &A2, &20, &08, &A2, &A9, &00, &85
 EQUB &3E, &A5, &31, &85, &3F, &A5, &32, &85
 EQUB &40, &A5, &33, &85, &41, &A5, &34, &85
 EQUB &42, &A5, &35, &2A, &20, &08, &A2, &A9
 EQUB &00, &85, &3E, &85, &3F, &A5, &31, &85
 EQUB &40, &A5, &32, &85, &41, &A5, &33, &85
 EQUB &42, &A5, &34, &2A, &20, &08, &A2, &A5
 EQUB &32, &2A, &A5, &31, &65, &35, &85, &35
 EQUB &90, &13, &E6, &34, &D0, &0F, &E6, &33
 EQUB &D0, &0B, &E6, &32, &D0, &07, &E6, &31
 EQUB &D0, &03, &4C, &0B, &A2, &60, &A2, &00
 EQUB &86, &35, &86, &2F, &A5, &2D, &10, &05
 EQUB &20, &93, &AD, &A2, &FF, &86, &2E, &A5
 EQUB &2A, &85, &34, &A5, &2B, &85, &33, &A5
 EQUB &2C, &85, &32, &A5, &2D, &85, &31, &A9

INCLUDE "library/common/main/variable/objpolygonaddrlo.asm"

 EQUB &06, &A9, &76, &D0, &02, &A9, &6C, &85    \ These bytes appear to be
 EQUB &4B, &A9, &04, &85, &4C, &A0, &00, &A5    \ unused
 EQUB &30, &91, &4B, &C8, &A5, &2E, &29, &80    \
 EQUB &85, &2E, &A5, &31, &29, &7F, &05, &2E    \ These values are workspace
 EQUB &91, &4B, &A5, &32, &C8, &91, &4B, &A5    \ noise and have no meaning
 EQUB &33, &C8, &91, &4B, &A5, &34, &C8, &91
 EQUB &4B, &60, &20, &F5, &A7, &A0, &04, &B1
 EQUB &4B, &85, &34, &88, &B1, &4B, &85, &33
 EQUB &88, &B1, &4B, &85, &32, &88, &B1, &4B
 EQUB &85, &2E, &88, &B1, &4B, &85, &30, &84
 EQUB &35, &84, &2F, &05, &2E, &05, &32, &05
 EQUB &33, &05, &34, &F0, &04, &A5, &2E, &09
 EQUB &80, &85, &31, &60, &20, &FE, &A3, &A5
 EQUB &31, &85, &2D, &A5, &32, &85, &2C, &A5
 EQUB &33, &85, &2B, &A5, &34, &85, &2A, &60
 EQUB &20, &1E, &A2, &4C, &86, &A6, &A5, &30
 EQUB &10, &F6, &20, &53, &A4, &20, &DA, &A1
 EQUB &D0, &32, &F0, &5C, &A5, &30, &C9, &A0
 EQUB &B0, &54, &C9, &99, &B0, &26, &69, &08
 EQUB &85, &30, &A5, &40, &85, &41, &A5, &3F

INCLUDE "library/common/main/variable/objpolygonaddrhi.asm"

 EQUB &D0, &04, &E6, &31, &F0, &8A, &60, &20    \ These bytes appear to be
 EQUB &6C, &A4, &20, &B6, &A4, &4C, &6C, &A4    \ unused
 EQUB &20, &FD, &A4, &4C, &7E, &AD, &20, &4E    \
 EQUB &A3, &20, &8D, &A3, &A5, &3B, &85, &2E    \ These values are workspace
 EQUB &A5, &3C, &85, &2F, &A5, &3D, &85, &30    \ noise and have no meaning
 EQUB &A5, &3E, &85, &31, &A5, &3F, &85, &32
 EQUB &A5, &40, &85, &33, &A5, &41, &85, &34
 EQUB &A5, &42, &85, &35, &60, &20, &7E, &AD
 EQUB &20, &4E, &A3, &F0, &F7, &20, &0B, &A5
 EQUB &4C, &5C, &A6, &20, &DA, &A1, &F0, &CC
 EQUB &A0, &00, &38, &A5, &30, &E5, &3D, &F0
 EQUB &77, &90, &37, &C9, &25, &B0, &DD, &48
 EQUB &29, &38, &F0, &19, &4A, &4A, &4A, &AA
 EQUB &A5, &41, &85, &42, &A5, &40, &85, &41
 EQUB &A5, &3F, &85, &40, &A5, &3E, &85, &3F
 EQUB &84, &3E, &CA, &D0, &EB, &68, &29, &07
 EQUB &F0, &4E, &AA, &46, &3E, &66, &3F, &66
 EQUB &40, &66, &41, &66, &42, &CA, &D0, &F3
 EQUB &F0, &3E, &38, &A5, &3D, &E5, &30, &C9
 EQUB &25, &B0, &81, &48, &29, &38, &F0, &19

INCLUDE "library/common/main/variable/objsentinel.asm"

 EQUB &3E               \ This byte appears to be unused

INCLUDE "library/common/main/variable/objtree.asm"
INCLUDE "library/common/main/variable/objboulder.asm"
INCLUDE "library/common/main/variable/objtower.asm"
INCLUDE "library/common/main/variable/objtextblock.asm"
INCLUDE "library/common/main/variable/objrobot.asm"
INCLUDE "library/common/main/variable/objsentry.asm"

INCLUDE "library/common/main/variable/xpolygonpointlo.asm"
INCLUDE "library/common/main/variable/drawviewyawhi.asm"

 EQUB &20, &F5, &A7, &20, &00, &A5, &A9, &FF    \ These bytes appear to be
 EQUB &60, &7F, &5E, &5B, &D8, &AA, &80, &31    \ unused
 EQUB &72, &17, &F8, &06, &7A, &12, &38, &A5    \
 EQUB &0B, &88, &79, &0E, &9F, &F3, &7C, &2A    \ These values are workspace
 EQUB &AC, &3F, &B5, &86, &34, &01, &A2, &7A    \ noise and have no meaning
 EQUB &7F, &63, &8E, &37, &EC, &82, &3F, &FF
 EQUB &FF, &C1, &7F, &FF, &FF, &FF, &FF, &85
 EQUB &4D, &84, &4E, &20, &85, &A3, &A0, &00
 EQUB &B1, &4D, &85, &48, &E6, &4D, &D0, &02
 EQUB &E6, &4E, &A5, &4D, &85, &4B, &A5, &4E
 EQUB &85, &4C, &20, &B5, &A3, &20, &F5, &A7
 EQUB &20, &AD, &A6, &18, &A5, &4D, &69, &05
 EQUB &85, &4D, &85, &4B, &A5, &4E, &69, &00
 EQUB &85, &4E, &85, &4C, &20, &00, &A5, &C6
 EQUB &48, &D0, &E2, &60, &20, &DA, &A8, &4C
 EQUB &27, &A9, &20, &FA, &92, &20, &DA, &A1
 EQUB &10, &08, &46, &2E, &20, &EA, &A8, &4C
 EQUB &16, &A9, &20, &81, &A3, &20, &B1, &A9
 EQUB &20, &DA, &A1, &F0, &09, &20, &F1, &A7
 EQUB &20, &AD, &A6, &4C, &0A, &A9, &20, &55
 EQUB &AA, &20, &B5, &A3, &A9, &FF, &60, &20
 EQUB &FA, &92, &20, &DA, &A1, &F0, &F5, &10
 EQUB &0A, &46, &2E, &20, &1B, &A9, &A9, &80
 EQUB &85, &2E, &60, &A5, &30, &C9, &81, &90
 EQUB &15, &20, &A5, &A6, &20, &36, &A9, &20
 EQUB &48, &AA, &20, &00, &A5, &20, &4C, &AA
 EQUB &20, &00, &A5, &4C, &7E, &AD, &A5, &30
 EQUB &C9, &73, &90, &C8, &20, &81, &A3, &20
 EQUB &53, &A4, &A9, &80, &85, &3D, &85, &3E
 EQUB &85, &3B, &20, &05, &A5, &A9, &5A, &A0
 EQUB &A9, &20, &97, &A8, &20, &D1, &AA, &A9
 EQUB &FF, &60, &09, &85, &A3, &59, &E8, &67
 EQUB &80, &1C, &9D, &07, &36, &80, &57, &BB
 EQUB &78, &DF, &80, &CA, &9A, &0E, &83, &84
 EQUB &8C, &BB, &CA, &6E, &81, &95, &96, &06
 EQUB &DE, &81, &0A, &C7, &6C, &52, &7F, &7D
 EQUB &AD, &90, &A1, &82, &FB, &62, &57, &2F
 EQUB &80, &6D, &63, &38, &2C, &20, &FA, &92
 EQUB &20, &D3, &A9, &E6, &4A, &4C, &9E, &A9
 EQUB &20, &FA, &92, &20, &D3, &A9, &A5, &4A
 EQUB &29, &02, &F0, &06, &20, &AA, &A9, &4C
 EQUB &7E, &AD, &46, &4A, &90, &15, &20, &C3
 EQUB &A9, &20, &85, &A3, &20, &56, &A6, &20
 EQUB &8D, &A3, &20, &99, &A6, &20, &D0, &A4
 EQUB &4C, &B7, &A7, &20, &81, &A3, &20, &56
 EQUB &A6, &A9, &72, &A0, &AA, &20, &97, &A8
 EQUB &4C, &D1, &AA, &A5, &30, &C9, &98, &B0
 EQUB &5F, &20, &85, &A3, &20, &55, &AA, &20
 EQUB &4E, &A3, &A5, &2E, &85, &3B, &C6, &3D
 EQUB &20, &05, &A5, &20, &E7, &A6, &20, &FE
 EQUB &A3, &A5, &34, &85, &4A, &05, &33, &05
 EQUB &32, &05, &31, &F0, &38, &A9, &A0, &85
 EQUB &30, &A0, &00, &84, &35, &A5, &31, &85
 EQUB &2E, &10, &03, &20, &6C, &A4, &20, &03
 EQUB &A3, &20, &7D, &A3, &20, &48, &AA, &20
 EQUB &56, &A6, &20, &F5, &A7, &20, &00, &A5
 EQUB &20, &8D, &A3, &20, &ED, &A7, &20, &B5
 EQUB &A3, &20, &4C, &AA, &20, &56, &A6, &20
 EQUB &F5, &A7, &4C, &00, &A5, &4C, &B2, &A3
 EQUB &00, &17, &41, &63, &63, &75, &72, &61
 EQUB &63, &79, &20, &6C

INCLUDE "library/common/main/subroutine/printcharacter.asm"
INCLUDE "library/common/main/subroutine/printvducharacter.asm"
INCLUDE "library/common/main/variable/vducounter.asm"
INCLUDE "library/common/main/variable/tokenoffset.asm"
INCLUDE "library/common/main/variable/vdushadowfront.asm"
INCLUDE "library/common/main/variable/vdushadowrear.asm"
INCLUDE "library/common/main/variable/token0.asm"
INCLUDE "library/common/main/variable/token1.asm"
INCLUDE "library/common/main/variable/token2.asm"
INCLUDE "library/common/main/variable/token3.asm"
INCLUDE "library/common/main/variable/token4.asm"
INCLUDE "library/common/main/variable/token5.asm"
INCLUDE "library/common/main/variable/token6.asm"
INCLUDE "library/common/main/variable/token7.asm"

 EQUB 0, 0, 0           \ These bytes appear to be unused

INCLUDE "library/common/main/variable/token8.asm"

 EQUB 0, 0, 0           \ These bytes appear to be unused

INCLUDE "library/common/main/variable/token9.asm"

 EQUB 0, 0, 0           \ These bytes appear to be unused

INCLUDE "library/common/main/variable/token10.asm"
INCLUDE "library/common/main/variable/token11.asm"
INCLUDE "library/common/main/variable/token12.asm"

 EQUB 0, 0, 0           \ These bytes appear to be unused

INCLUDE "library/common/main/variable/token13.asm"
INCLUDE "library/common/main/variable/token14.asm"
INCLUDE "library/common/main/variable/token15.asm"
INCLUDE "library/common/main/variable/token16.asm"
INCLUDE "library/common/main/variable/token17.asm"
INCLUDE "library/common/main/variable/musicdata.asm"
INCLUDE "library/common/main/variable/icondata.asm"

\ ******************************************************************************
\
\       Name: soundData
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.soundData

 EQUB &00, &81, &94, &00, &30, &A8, &0C, &80
 EQUB &00, &41, &94, &00, &1E, &A1, &0C, &80
 EQUB &00, &81, &DF, &E0, &64, &08, &FF, &80
 EQUB &01, &21, &0B, &2B, &22, &08, &3E, &00
 EQUB &01, &21, &DA, &8B, &22, &08, &14, &07
 EQUB &02, &41, &08, &00, &90, &08, &14, &0E
 EQUB &00, &81, &02, &00, &9A, &98, &01, &80
 EQUB &99, &00, &06, &A5, &19, &48, &A5, &1A

\ ******************************************************************************
\
\       Name: LAC40
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.LAC40

 EQUB &02, &01, &FF, &00, &01, &01, &08, &01
 EQUB &06, &FA, &00, &01, &01, &00, &82, &01
 EQUB &FF, &00, &02, &01, &07, &F0, &0F, &C9
 EQUB &2B, &D0, &03, &20, &8C, &8A, &C6, &1B
 EQUB &20, &7B, &A0, &4C, &73, &AC, &20, &8C
 EQUB &8A, &C6, &1B, &20, &7B, &A0, &90, &03
 EQUB &20, &8F, &AD, &85, &27, &4C, &23, &AC
 EQUB &20, &EC, &AD, &F0, &1E, &10, &1B, &A5

INCLUDE "library/common/main/variable/sin.asm"
INCLUDE "library/common/main/variable/stripdata.asm"
INCLUDE "library/common/main/variable/xpolygonleft.asm"
INCLUDE "library/common/main/variable/tilesataltitude.asm"

 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These bytes appear to be
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ unused
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These values are workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise and have no meaning
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF

INCLUDE "library/common/main/variable/xpolygonright.asm"
INCLUDE "library/common/main/variable/maxaltitude.asm"

 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ These bytes appear to be
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ unused
                                                \
                                                \ These values are workspace
                                                \ noise and have no meaning

INCLUDE "library/common/main/variable/xtilemaxaltitude.asm"
INCLUDE "library/common/main/variable/ztilemaxaltitude.asm"

 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ These bytes appear to be
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ unused
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \
 EQUB &FF, &FF, &00, &00, &FF, &BF, &00, &00    \ These values are workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise and have no meaning
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF

\ ******************************************************************************
\
\       Name: LB000
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.LB000

 EQUB &00, &06, &12, &0C

\ ******************************************************************************
\
\       Name: LB004
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.LB004

 EQUB 0

\ ******************************************************************************
\
\       Name: LB005
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.LB005

 EQUB 0      

\ ******************************************************************************
\
\       Name: sub_CB006
\       Type: Variable
\   Category: ???
\    Summary: ???
\
\ ******************************************************************************

.sub_CB006

 LDA L0094                              ; B006: A5 94       ..
 ASL A                                  ; B008: 0A          .
 ASL A                                  ; B009: 0A          .
 ADC L0094                              ; B00A: 65 94       e.
 EOR #&FF                               ; B00C: 49 FF       I.
 SEC                                    ; B00E: 38          8
 ADC #&C8                               ; B00F: 69 C8       i.
 TAX                                    ; B011: AA          .
 STX LB004                              ; B012: 8E 04 B0    ...
 CPX #&C8                               ; B015: E0 C8       ..
 BCS CB03F                              ; B017: B0 26       .&
 LDA #&D9                               ; B019: A9 D9       ..
 STA CB072+2,X                            ; B01B: 9D 72 B0    .r.
 STA CB15D+2,X                            ; B01E: 9D 5F B1    ._.
 STA CB258+2,X                            ; B021: 9D 58 B2    .X.
 STA CB345+2,X                            ; B024: 9D 45 B3    .E.
 STA CB432+2,X                            ; B027: 9D 32 B4    .2.
 CPX #&C3                               ; B02A: E0 C3       ..
 BCS CB03F                              ; B02C: B0 11       ..
 LDA #0                                 ; B02E: A9 00       ..
 STA CB076+1,X                            ; B030: 9D 77 B0    .w.
 STA CB163+1,X                            ; B033: 9D 64 B1    .d.
 STA CB25C+1,X                            ; B036: 9D 5D B2    .].
 STA CB349+1,X                            ; B039: 9D 4A B3    .J.
 STA CB436+1,X                            ; B03C: 9D 37 B4    .7.

.CB03F

 LDY lastPanKeyPressed                              ; B03F: A4 08       ..
 LDA LB000,Y                            ; B041: B9 00 B0    ...
 STA CB05B+1                              ; B044: 8D 5C B0    .\.
 STA CB148+1                              ; B047: 8D 49 B1    .I.
 STA CB241+1                              ; B04A: 8D 42 B2    .B.
 STA CB32E+1                              ; B04D: 8D 2F B3    ./.
 STA CB41B+1                              ; B050: 8D 1C B4    ...
 LDX #&28 ; '('                         ; B053: A2 28       .(
 LDY L7FE8                              ; B055: AC E8 7F    ...
 NOP                                    ; B058: EA          .
 NOP                                    ; B059: EA          .
 CLC                                    ; B05A: 18          .

.CB05B

 BCC CB073                              ; B05B: 90 16       ..

 LDA L7C00+&01,X                            ; B05D: BD 01 7C    ..|
 JMP CB073                              ; B060: 4C 73 B0    Ls.

 LDA L7C00+&27,X
 JMP CB073

 LDA L7C00+&28,X
 JMP CB073

 TYA

.CB072

 LDY L7C00,X

.CB073

 STA L7C00,X                            ; B073: 9D 00 7C    ..|

.CB076

 ADC #1                                 ; B076: 69 01       i.
 STA L7C00+&01,X                            ; B078: 9D 01 7C    ..|
 ADC #1                                 ; B07B: 69 01       i.
 STA L7C00+&02,X                            ; B07D: 9D 02 7C    ..|
 ADC #1                                 ; B080: 69 01       i.
 STA L7C00+&03,X                            ; B082: 9D 03 7C    ..|
 ADC #1                                 ; B085: 69 01       i.
 STA L7C00+&04,X                            ; B087: 9D 04 7C    ..|
 ADC #1                                 ; B08A: 69 01       i.
 STA L7C00+&05,X                            ; B08C: 9D 05 7C    ..|
 ADC #1                                 ; B08F: 69 01       i.
 STA L7C00+&06,X                            ; B091: 9D 06 7C    ..|
 ADC #1                                 ; B094: 69 01       i.
 STA L7C00+&07,X                            ; B096: 9D 07 7C    ..|
 ADC #1                                 ; B099: 69 01       i.
 STA L7C00+&08,X                            ; B09B: 9D 08 7C    ..|
 ADC #1                                 ; B09E: 69 01       i.
 STA L7C00+&09,X                            ; B0A0: 9D 09 7C    ..|
 ADC #1                                 ; B0A3: 69 01       i.
 STA L7C00+&0A,X                            ; B0A5: 9D 0A 7C    ..|
 ADC #1                                 ; B0A8: 69 01       i.
 STA L7C00+&0B,X                            ; B0AA: 9D 0B 7C    ..|
 ADC #1                                 ; B0AD: 69 01       i.
 STA L7C00+&0C,X                            ; B0AF: 9D 0C 7C    ..|
 ADC #1                                 ; B0B2: 69 01       i.
 STA L7C00+&0D,X                            ; B0B4: 9D 0D 7C    ..|
 ADC #1                                 ; B0B7: 69 01       i.
 STA L7C00+&0E,X                            ; B0B9: 9D 0E 7C    ..|
 ADC #1                                 ; B0BC: 69 01       i.
 STA L7C00+&0F,X                            ; B0BE: 9D 0F 7C    ..|
 ADC #1                                 ; B0C1: 69 01       i.
 STA L7C00+&10,X                            ; B0C3: 9D 10 7C    ..|
 ADC #1                                 ; B0C6: 69 01       i.
 STA L7C00+&11,X                            ; B0C8: 9D 11 7C    ..|
 ADC #1                                 ; B0CB: 69 01       i.
 STA L7C00+&12,X                            ; B0CD: 9D 12 7C    ..|
 ADC #1                                 ; B0D0: 69 01       i.
 STA L7C00+&13,X                            ; B0D2: 9D 13 7C    ..|
 ADC #1                                 ; B0D5: 69 01       i.
 STA L7C00+&14,X                            ; B0D7: 9D 14 7C    ..|
 ADC #1                                 ; B0DA: 69 01       i.
 STA L7C00+&15,X                            ; B0DC: 9D 15 7C    ..|
 ADC #1                                 ; B0DF: 69 01       i.
 STA L7C00+&16,X                            ; B0E1: 9D 16 7C    ..|
 ADC #1                                 ; B0E4: 69 01       i.
 STA L7C00+&17,X                            ; B0E6: 9D 17 7C    ..|
 ADC #1                                 ; B0E9: 69 01       i.
 STA L7C00+&18,X                            ; B0EB: 9D 18 7C    ..|
 ADC #1                                 ; B0EE: 69 01       i.
 STA L7C00+&19,X                            ; B0F0: 9D 19 7C    ..|
 ADC #1                                 ; B0F3: 69 01       i.
 STA L7C00+&1A,X                            ; B0F5: 9D 1A 7C    ..|
 ADC #1                                 ; B0F8: 69 01       i.
 STA L7C00+&1B,X                            ; B0FA: 9D 1B 7C    ..|
 ADC #1                                 ; B0FD: 69 01       i.
 STA L7C00+&1C,X                            ; B0FF: 9D 1C 7C    ..|
 ADC #1                                 ; B102: 69 01       i.
 STA L7C00+&1D,X                            ; B104: 9D 1D 7C    ..|
 ADC #1                                 ; B107: 69 01       i.
 STA L7C00+&1E,X                            ; B109: 9D 1E 7C    ..|
 ADC #1                                 ; B10C: 69 01       i.
 STA L7C00+&1F,X                            ; B10E: 9D 1F 7C    ..|
 ADC #1                                 ; B111: 69 01       i.
 STA L7C00+&20,X                            ; B113: 9D 20 7C    . |
 ADC #1                                 ; B116: 69 01       i.
 STA L7C00+&21,X                            ; B118: 9D 21 7C    .!|
 ADC #1                                 ; B11B: 69 01       i.
 STA L7C00+&22,X                            ; B11D: 9D 22 7C    ."|
 ADC #1                                 ; B120: 69 01       i.
 STA L7C00+&23,X                            ; B122: 9D 23 7C    .#|
 ADC #1                                 ; B125: 69 01       i.
 STA L7C00+&24,X                            ; B127: 9D 24 7C    .$|
 ADC #1                                 ; B12A: 69 01       i.
 STA L7C00+&25,X                            ; B12C: 9D 25 7C    .%|
 ADC #1                                 ; B12F: 69 01       i.
 STA L7C00+&26,X                            ; B131: 9D 26 7C    .&|
 ADC #1                                 ; B134: 69 01       i.
 STA L7C00+&27,X                            ; B136: 9D 27 7C    .'|
 TXA                                    ; B139: 8A          .
 CLC                                    ; B13A: 18          .
 ADC #&28 ; '('                         ; B13B: 69 28       i(
 TAX                                    ; B13D: AA          .
 CPX #&C8                               ; B13E: E0 C8       ..
 BCS CB145                              ; B140: B0 03       ..
 JMP CB05B                              ; B142: 4C 5B B0    L[.

.CB145

 LDX #0                                 ; B145: A2 00       ..
 CLC                                    ; B147: 18          .

.CB148

 BCC CB160                              ; B148: 90 16       ..
 LDA L7C00+&C9,X                            ; B14A: BD C9 7C    ..|
 JMP CB160                              ; B14D: 4C 60 B1    L`.

 LDA L7C00+&EF,X                            ; B150: BD EF 7C    ..|
 JMP CB160                              ; B153: 4C 60 B1    L`.

 LDA L7C00+&F0,X                            ; B156: BD F0 7C    ..|
 JMP CB160                              ; B159: 4C 60 B1    L`.

 TYA                                    ; B15C: 98          .

.CB15D

 LDY L7C00+&C8,X                            ; B15D: BC C8 7C    ..|

.CB160

 STA L7C00+&C8,X                            ; B160: 9D C8 7C    ..|

.CB163

 ADC #1                                 ; B163: 69 01       i.
 STA L7C00+&C9,X                            ; B165: 9D C9 7C    ..|
 ADC #1                                 ; B168: 69 01       i.
 STA L7C00+&CA,X                            ; B16A: 9D CA 7C    ..|
 ADC #1                                 ; B16D: 69 01       i.
 STA L7C00+&CB,X                            ; B16F: 9D CB 7C    ..|
 ADC #1                                 ; B172: 69 01       i.
 STA L7C00+&CC,X                            ; B174: 9D CC 7C    ..|
 ADC #1                                 ; B177: 69 01       i.
 STA L7C00+&CD,X                            ; B179: 9D CD 7C    ..|
 ADC #1                                 ; B17C: 69 01       i.
 STA L7C00+&CE,X                            ; B17E: 9D CE 7C    ..|
 ADC #1                                 ; B181: 69 01       i.
 STA L7C00+&CF,X                            ; B183: 9D CF 7C    ..|
 ADC #1                                 ; B186: 69 01       i.
 STA L7C00+&D0,X                            ; B188: 9D D0 7C    ..|
 ADC #1                                 ; B18B: 69 01       i.
 STA L7C00+&D1,X                            ; B18D: 9D D1 7C    ..|
 ADC #1                                 ; B190: 69 01       i.
 STA L7C00+&D2,X                            ; B192: 9D D2 7C    ..|
 ADC #1                                 ; B195: 69 01       i.
 STA L7C00+&D3,X                            ; B197: 9D D3 7C    ..|
 ADC #1                                 ; B19A: 69 01       i.
 STA L7C00+&D4,X                            ; B19C: 9D D4 7C    ..|
 ADC #1                                 ; B19F: 69 01       i.
 STA L7C00+&D5,X                            ; B1A1: 9D D5 7C    ..|
 ADC #1                                 ; B1A4: 69 01       i.
 STA L7C00+&D6,X                            ; B1A6: 9D D6 7C    ..|
 ADC #1                                 ; B1A9: 69 01       i.
 STA L7C00+&D7,X                            ; B1AB: 9D D7 7C    ..|
 ADC #1                                 ; B1AE: 69 01       i.
 STA L7C00+&D8,X                            ; B1B0: 9D D8 7C    ..|
 ADC #1                                 ; B1B3: 69 01       i.
 STA L7C00+&D9,X                            ; B1B5: 9D D9 7C    ..|
 ADC #1                                 ; B1B8: 69 01       i.
 STA L7C00+&DA,X                            ; B1BA: 9D DA 7C    ..|
 ADC #1                                 ; B1BD: 69 01       i.
 STA L7C00+&DB,X                            ; B1BF: 9D DB 7C    ..|
 ADC #1                                 ; B1C2: 69 01       i.
 STA L7C00+&DC,X                            ; B1C4: 9D DC 7C    ..|
 ADC #1                                 ; B1C7: 69 01       i.
 STA L7C00+&DD,X                            ; B1C9: 9D DD 7C    ..|
 ADC #1                                 ; B1CC: 69 01       i.
 STA L7C00+&DE,X                            ; B1CE: 9D DE 7C    ..|
 ADC #1                                 ; B1D1: 69 01       i.
 STA L7C00+&DF,X                            ; B1D3: 9D DF 7C    ..|
 ADC #1                                 ; B1D6: 69 01       i.
 STA L7C00+&E0,X                            ; B1D8: 9D E0 7C    ..|
 ADC #1                                 ; B1DB: 69 01       i.
 STA L7C00+&E1,X                            ; B1DD: 9D E1 7C    ..|
 ADC #1                                 ; B1E0: 69 01       i.
 STA L7C00+&E2,X                            ; B1E2: 9D E2 7C    ..|
 ADC #1                                 ; B1E5: 69 01       i.
 STA L7C00+&E3,X                            ; B1E7: 9D E3 7C    ..|
 ADC #1                                 ; B1EA: 69 01       i.
 STA L7C00+&E4,X                            ; B1EC: 9D E4 7C    ..|
 ADC #1                                 ; B1EF: 69 01       i.
 STA L7C00+&E5,X                            ; B1F1: 9D E5 7C    ..|
 ADC #1                                 ; B1F4: 69 01       i.
 STA L7C00+&E6,X                            ; B1F6: 9D E6 7C    ..|
 ADC #1                                 ; B1F9: 69 01       i.
 STA L7C00+&E7,X                            ; B1FB: 9D E7 7C    ..|
 ADC #1                                 ; B1FE: 69 01       i.
 STA L7C00+&E8,X                            ; B200: 9D E8 7C    ..|
 ADC #1                                 ; B203: 69 01       i.
 STA L7C00+&E9,X                            ; B205: 9D E9 7C    ..|
 ADC #1                                 ; B208: 69 01       i.
 STA L7C00+&EA,X                            ; B20A: 9D EA 7C    ..|
 ADC #1                                 ; B20D: 69 01       i.
 STA L7C00+&EB,X                            ; B20F: 9D EB 7C    ..|
 ADC #1                                 ; B212: 69 01       i.
 STA L7C00+&EC,X                            ; B214: 9D EC 7C    ..|
 ADC #1                                 ; B217: 69 01       i.
 STA L7C00+&ED,X                            ; B219: 9D ED 7C    ..|
 ADC #1                                 ; B21C: 69 01       i.
 STA L7C00+&EE,X                            ; B21E: 9D EE 7C    ..|
 ADC #1                                 ; B221: 69 01       i.
 STA L7C00+&EF,X                            ; B223: 9D EF 7C    ..|
 TXA                                    ; B226: 8A          .
 CLC                                    ; B227: 18          .
 ADC #&28 ; '('                         ; B228: 69 28       i(
 TAX                                    ; B22A: AA          .
 CPX #&C8                               ; B22B: E0 C8       ..
 BCS CB232                              ; B22D: B0 03       ..
 JMP CB148                              ; B22F: 4C 48 B1    LH.

.CB232

 STY LB005                              ; B232: 8C 05 B0    ...
 JSR sub_C9748                          ; B235: 20 48 97     H.
 JSR sub_C9596                          ; B238: 20 96 95     ..
 LDY LB005                              ; B23B: AC 05 B0    ...
 LDX #0                                 ; B23E: A2 00       ..
 CLC                                    ; B240: 18          .

.CB241

 BCC CB259                              ; B241: 90 16       ..
 LDA L7D90+&01,X                            ; B243: BD 91 7D    ..}
 JMP CB259                              ; B246: 4C 59 B2    LY.

 LDA L7D90+&27,X                            ; B249: BD B7 7D    ..}
 JMP CB259                              ; B24C: 4C 59 B2    LY.

 LDA L7D90+&28,X                            ; B249: BD B7 7D    ..}
 JMP CB259                              ; B24C: 4C 59 B2    LY.

 TYA

.CB258

 LDY L7D90,X

.CB259

 STA L7D90,X                            ; B259: 9D 90 7D    ..}

.CB25C

 ADC #1                                 ; B25C: 69 01       i.
 STA L7D90+&01,X                            ; B25E: 9D 91 7D    ..}
 ADC #1                                 ; B261: 69 01       i.
 STA L7D90+&02,X                            ; B263: 9D 92 7D    ..}
 ADC #1                                 ; B266: 69 01       i.
 STA L7D90+&03,X                            ; B268: 9D 93 7D    ..}
 ADC #1                                 ; B26B: 69 01       i.
 STA L7D90+&04,X                            ; B26D: 9D 94 7D    ..}
 ADC #1                                 ; B270: 69 01       i.
 STA L7D90+&05,X                            ; B272: 9D 95 7D    ..}
 ADC #1                                 ; B275: 69 01       i.
 STA L7D90+&06,X                            ; B277: 9D 96 7D    ..}
 ADC #1                                 ; B27A: 69 01       i.
 STA L7D90+&07,X                            ; B27C: 9D 97 7D    ..}
 ADC #1                                 ; B27F: 69 01       i.
 STA L7D90+&08,X                            ; B281: 9D 98 7D    ..}
 ADC #1                                 ; B284: 69 01       i.
 STA L7D90+&09,X                            ; B286: 9D 99 7D    ..}
 ADC #1                                 ; B289: 69 01       i.
 STA L7D90+&0A,X                            ; B28B: 9D 9A 7D    ..}
 ADC #1                                 ; B28E: 69 01       i.
 STA L7D90+&0B,X                            ; B290: 9D 9B 7D    ..}
 ADC #1                                 ; B293: 69 01       i.
 STA L7D90+&0C,X                            ; B295: 9D 9C 7D    ..}
 ADC #1                                 ; B298: 69 01       i.
 STA L7D90+&0D,X                            ; B29A: 9D 9D 7D    ..}
 ADC #1                                 ; B29D: 69 01       i.
 STA L7D90+&0E,X                            ; B29F: 9D 9E 7D    ..}
 ADC #1                                 ; B2A2: 69 01       i.
 STA L7D90+&0F,X                            ; B2A4: 9D 9F 7D    ..}
 ADC #1                                 ; B2A7: 69 01       i.
 STA L7D90+&10,X                            ; B2A9: 9D A0 7D    ..}
 ADC #1                                 ; B2AC: 69 01       i.
 STA L7D90+&11,X                            ; B2AE: 9D A1 7D    ..}
 ADC #1                                 ; B2B1: 69 01       i.
 STA L7D90+&12,X                            ; B2B3: 9D A2 7D    ..}
 ADC #1                                 ; B2B6: 69 01       i.
 STA L7D90+&13,X                            ; B2B8: 9D A3 7D    ..}
 ADC #1                                 ; B2BB: 69 01       i.
 STA L7D90+&14,X                            ; B2BD: 9D A4 7D    ..}
 ADC #1                                 ; B2C0: 69 01       i.
 STA L7D90+&15,X                            ; B2C2: 9D A5 7D    ..}
 ADC #1                                 ; B2C5: 69 01       i.
 STA L7D90+&16,X                            ; B2C7: 9D A6 7D    ..}
 ADC #1                                 ; B2CA: 69 01       i.
 STA L7D90+&17,X                            ; B2CC: 9D A7 7D    ..}
 ADC #1                                 ; B2CF: 69 01       i.
 STA L7D90+&18,X                            ; B2D1: 9D A8 7D    ..}
 ADC #1                                 ; B2D4: 69 01       i.
 STA L7D90+&19,X                            ; B2D6: 9D A9 7D    ..}
 ADC #1                                 ; B2D9: 69 01       i.
 STA L7D90+&1A,X                            ; B2DB: 9D AA 7D    ..}
 ADC #1                                 ; B2DE: 69 01       i.
 STA L7D90+&1B,X                            ; B2E0: 9D AB 7D    ..}
 ADC #1                                 ; B2E3: 69 01       i.
 STA L7D90+&1C,X                            ; B2E5: 9D AC 7D    ..}
 ADC #1                                 ; B2E8: 69 01       i.
 STA L7D90+&1D,X                            ; B2EA: 9D AD 7D    ..}
 ADC #1                                 ; B2ED: 69 01       i.
 STA L7D90+&1E,X                            ; B2EF: 9D AE 7D    ..}
 ADC #1                                 ; B2F2: 69 01       i.
 STA L7D90+&1F,X                            ; B2F4: 9D AF 7D    ..}
 ADC #1                                 ; B2F7: 69 01       i.
 STA L7D90+&20,X                            ; B2F9: 9D B0 7D    ..}
 ADC #1                                 ; B2FC: 69 01       i.
 STA L7D90+&21,X                            ; B2FE: 9D B1 7D    ..}
 ADC #1                                 ; B301: 69 01       i.
 STA L7D90+&22,X                            ; B303: 9D B2 7D    ..}
 ADC #1                                 ; B306: 69 01       i.
 STA L7D90+&23,X                            ; B308: 9D B3 7D    ..}
 ADC #1                                 ; B30B: 69 01       i.
 STA L7D90+&24,X                            ; B30D: 9D B4 7D    ..}
 ADC #1                                 ; B310: 69 01       i.
 STA L7D90+&25,X                            ; B312: 9D B5 7D    ..}
 ADC #1                                 ; B315: 69 01       i.
 STA L7D90+&26,X                            ; B317: 9D B6 7D    ..}
 ADC #1                                 ; B31A: 69 01       i.
 STA L7D90+&27,X                            ; B31C: 9D B7 7D    ..}
 TXA                                    ; B31F: 8A          .
 CLC                                    ; B320: 18          .
 ADC #&28 ; '('                         ; B321: 69 28       i(
 TAX                                    ; B323: AA          .
 CPX #&C8                               ; B324: E0 C8       ..
 BCS CB32B                              ; B326: B0 03       ..
 JMP CB241                              ; B328: 4C 41 B2    LA.

.CB32B

 LDX #0                                 ; B32B: A2 00       ..
 CLC                                    ; B32D: 18          .

.CB32E

 BCC CB346                              ; B32E: 90 16       ..
 LDA L7E58+&01,X                            ; B330: BD 59 7E    .Y~
 JMP CB346                              ; B333: 4C 46 B3    LF.

 LDA L7E58+&27,X                            ; B249: BD B7 7D    ..}
 JMP CB346                              ; B24C: 4C 59 B2    LY.

 LDA L7E58+&28,X                            ; B249: BD B7 7D    ..}
 JMP CB346                              ; B24C: 4C 59 B2    LY.

 TYA

.CB345

 LDY L7E58,X

.CB346

 STA L7E58,X                            ; B346: 9D 58 7E    .X~

.CB349

 ADC #1                                 ; B25C: 69 01       i.
 STA L7E58+&01,X                            ; B25E: 9D 91 7D    ..}
 ADC #1                                 ; B261: 69 01       i.
 STA L7E58+&02,X                            ; B263: 9D 92 7D    ..}
 ADC #1                                 ; B266: 69 01       i.
 STA L7E58+&03,X                            ; B268: 9D 93 7D    ..}
 ADC #1                                 ; B26B: 69 01       i.
 STA L7E58+&04,X                            ; B26D: 9D 94 7D    ..}
 ADC #1                                 ; B270: 69 01       i.
 STA L7E58+&05,X                            ; B272: 9D 95 7D    ..}
 ADC #1                                 ; B275: 69 01       i.
 STA L7E58+&06,X                            ; B277: 9D 96 7D    ..}
 ADC #1                                 ; B27A: 69 01       i.
 STA L7E58+&07,X                            ; B27C: 9D 97 7D    ..}
 ADC #1                                 ; B27F: 69 01       i.
 STA L7E58+&08,X                            ; B281: 9D 98 7D    ..}
 ADC #1                                 ; B284: 69 01       i.
 STA L7E58+&09,X                            ; B286: 9D 99 7D    ..}
 ADC #1                                 ; B289: 69 01       i.
 STA L7E58+&0A,X                            ; B28B: 9D 9A 7D    ..}
 ADC #1                                 ; B28E: 69 01       i.
 STA L7E58+&0B,X                            ; B290: 9D 9B 7D    ..}
 ADC #1                                 ; B293: 69 01       i.
 STA L7E58+&0C,X                            ; B295: 9D 9C 7D    ..}
 ADC #1                                 ; B298: 69 01       i.
 STA L7E58+&0D,X                            ; B29A: 9D 9D 7D    ..}
 ADC #1                                 ; B29D: 69 01       i.
 STA L7E58+&0E,X                            ; B29F: 9D 9E 7D    ..}
 ADC #1                                 ; B2A2: 69 01       i.
 STA L7E58+&0F,X                            ; B2A4: 9D 9F 7D    ..}
 ADC #1                                 ; B2A7: 69 01       i.
 STA L7E58+&10,X                            ; B2A9: 9D A0 7D    ..}
 ADC #1                                 ; B2AC: 69 01       i.
 STA L7E58+&11,X                            ; B2AE: 9D A1 7D    ..}
 ADC #1                                 ; B2B1: 69 01       i.
 STA L7E58+&12,X                            ; B2B3: 9D A2 7D    ..}
 ADC #1                                 ; B2B6: 69 01       i.
 STA L7E58+&13,X                            ; B2B8: 9D A3 7D    ..}
 ADC #1                                 ; B2BB: 69 01       i.
 STA L7E58+&14,X                            ; B2BD: 9D A4 7D    ..}
 ADC #1                                 ; B2C0: 69 01       i.
 STA L7E58+&15,X                            ; B2C2: 9D A5 7D    ..}
 ADC #1                                 ; B2C5: 69 01       i.
 STA L7E58+&16,X                            ; B2C7: 9D A6 7D    ..}
 ADC #1                                 ; B2CA: 69 01       i.
 STA L7E58+&17,X                            ; B2CC: 9D A7 7D    ..}
 ADC #1                                 ; B2CF: 69 01       i.
 STA L7E58+&18,X                            ; B2D1: 9D A8 7D    ..}
 ADC #1                                 ; B2D4: 69 01       i.
 STA L7E58+&19,X                            ; B2D6: 9D A9 7D    ..}
 ADC #1                                 ; B2D9: 69 01       i.
 STA L7E58+&1A,X                            ; B2DB: 9D AA 7D    ..}
 ADC #1                                 ; B2DE: 69 01       i.
 STA L7E58+&1B,X                            ; B2E0: 9D AB 7D    ..}
 ADC #1                                 ; B2E3: 69 01       i.
 STA L7E58+&1C,X                            ; B2E5: 9D AC 7D    ..}
 ADC #1                                 ; B2E8: 69 01       i.
 STA L7E58+&1D,X                            ; B2EA: 9D AD 7D    ..}
 ADC #1                                 ; B2ED: 69 01       i.
 STA L7E58+&1E,X                            ; B2EF: 9D AE 7D    ..}
 ADC #1                                 ; B2F2: 69 01       i.
 STA L7E58+&1F,X                            ; B2F4: 9D AF 7D    ..}
 ADC #1                                 ; B2F7: 69 01       i.
 STA L7E58+&20,X                            ; B2F9: 9D B0 7D    ..}
 ADC #1                                 ; B2FC: 69 01       i.
 STA L7E58+&21,X                            ; B2FE: 9D B1 7D    ..}
 ADC #1                                 ; B301: 69 01       i.
 STA L7E58+&22,X                            ; B303: 9D B2 7D    ..}
 ADC #1                                 ; B306: 69 01       i.
 STA L7E58+&23,X                            ; B308: 9D B3 7D    ..}
 ADC #1                                 ; B30B: 69 01       i.
 STA L7E58+&24,X                            ; B30D: 9D B4 7D    ..}
 ADC #1                                 ; B310: 69 01       i.
 STA L7E58+&25,X                            ; B312: 9D B5 7D    ..}
 ADC #1                                 ; B315: 69 01       i.
 STA L7E58+&26,X                            ; B317: 9D B6 7D    ..}
 ADC #1                                 ; B31A: 69 01       i.
 STA L7E58+&27,X                            ; B31C: 9D B7 7D    ..}
 TXA                                    ; B40C: 8A          .
 CLC                                    ; B40D: 18          .
 ADC #&28 ; '('                         ; B40E: 69 28       i(
 TAX                                    ; B410: AA          .
 CPX #&C8                               ; B411: E0 C8       ..
 BCS CB418                              ; B413: B0 03       ..
 JMP CB32E                              ; B415: 4C 2E B3    L..

.CB418

 LDX #0                                 ; B418: A2 00       ..
 CLC                                    ; B41A: 18          .

.CB41B

 BCC CB433                              ; B41B: 90 16       ..
 LDA L7F20+&01,X                            ; B41D: BD 21 7F    .!.
 JMP CB433                              ; B420: 4C 33 B4    L3.

 LDA L7F20+&27,X                            ; B249: BD B7 7D    ..}
 JMP CB433                              ; B24C: 4C 59 B2    LY.

 LDA L7F20+&28,X                            ; B249: BD B7 7D    ..}
 JMP CB433                              ; B24C: 4C 59 B2    LY.

 TYA

.CB432

 LDY L7F20,X

.CB433

 STA L7F20,X                            ; B433: 9D 20 7F    . .

.CB436

 ADC #1                                 ; B25C: 69 01       i.
 STA L7F20+&01,X                            ; B25E: 9D 91 7D    ..}
 ADC #1                                 ; B261: 69 01       i.
 STA L7F20+&02,X                            ; B263: 9D 92 7D    ..}
 ADC #1                                 ; B266: 69 01       i.
 STA L7F20+&03,X                            ; B268: 9D 93 7D    ..}
 ADC #1                                 ; B26B: 69 01       i.
 STA L7F20+&04,X                            ; B26D: 9D 94 7D    ..}
 ADC #1                                 ; B270: 69 01       i.
 STA L7F20+&05,X                            ; B272: 9D 95 7D    ..}
 ADC #1                                 ; B275: 69 01       i.
 STA L7F20+&06,X                            ; B277: 9D 96 7D    ..}
 ADC #1                                 ; B27A: 69 01       i.
 STA L7F20+&07,X                            ; B27C: 9D 97 7D    ..}
 ADC #1                                 ; B27F: 69 01       i.
 STA L7F20+&08,X                            ; B281: 9D 98 7D    ..}
 ADC #1                                 ; B284: 69 01       i.
 STA L7F20+&09,X                            ; B286: 9D 99 7D    ..}
 ADC #1                                 ; B289: 69 01       i.
 STA L7F20+&0A,X                            ; B28B: 9D 9A 7D    ..}
 ADC #1                                 ; B28E: 69 01       i.
 STA L7F20+&0B,X                            ; B290: 9D 9B 7D    ..}
 ADC #1                                 ; B293: 69 01       i.
 STA L7F20+&0C,X                            ; B295: 9D 9C 7D    ..}
 ADC #1                                 ; B298: 69 01       i.
 STA L7F20+&0D,X                            ; B29A: 9D 9D 7D    ..}
 ADC #1                                 ; B29D: 69 01       i.
 STA L7F20+&0E,X                            ; B29F: 9D 9E 7D    ..}
 ADC #1                                 ; B2A2: 69 01       i.
 STA L7F20+&0F,X                            ; B2A4: 9D 9F 7D    ..}
 ADC #1                                 ; B2A7: 69 01       i.
 STA L7F20+&10,X                            ; B2A9: 9D A0 7D    ..}
 ADC #1                                 ; B2AC: 69 01       i.
 STA L7F20+&11,X                            ; B2AE: 9D A1 7D    ..}
 ADC #1                                 ; B2B1: 69 01       i.
 STA L7F20+&12,X                            ; B2B3: 9D A2 7D    ..}
 ADC #1                                 ; B2B6: 69 01       i.
 STA L7F20+&13,X                            ; B2B8: 9D A3 7D    ..}
 ADC #1                                 ; B2BB: 69 01       i.
 STA L7F20+&14,X                            ; B2BD: 9D A4 7D    ..}
 ADC #1                                 ; B2C0: 69 01       i.
 STA L7F20+&15,X                            ; B2C2: 9D A5 7D    ..}
 ADC #1                                 ; B2C5: 69 01       i.
 STA L7F20+&16,X                            ; B2C7: 9D A6 7D    ..}
 ADC #1                                 ; B2CA: 69 01       i.
 STA L7F20+&17,X                            ; B2CC: 9D A7 7D    ..}
 ADC #1                                 ; B2CF: 69 01       i.
 STA L7F20+&18,X                            ; B2D1: 9D A8 7D    ..}
 ADC #1                                 ; B2D4: 69 01       i.
 STA L7F20+&19,X                            ; B2D6: 9D A9 7D    ..}
 ADC #1                                 ; B2D9: 69 01       i.
 STA L7F20+&1A,X                            ; B2DB: 9D AA 7D    ..}
 ADC #1                                 ; B2DE: 69 01       i.
 STA L7F20+&1B,X                            ; B2E0: 9D AB 7D    ..}
 ADC #1                                 ; B2E3: 69 01       i.
 STA L7F20+&1C,X                            ; B2E5: 9D AC 7D    ..}
 ADC #1                                 ; B2E8: 69 01       i.
 STA L7F20+&1D,X                            ; B2EA: 9D AD 7D    ..}
 ADC #1                                 ; B2ED: 69 01       i.
 STA L7F20+&1E,X                            ; B2EF: 9D AE 7D    ..}
 ADC #1                                 ; B2F2: 69 01       i.
 STA L7F20+&1F,X                            ; B2F4: 9D AF 7D    ..}
 ADC #1                                 ; B2F7: 69 01       i.
 STA L7F20+&20,X                            ; B2F9: 9D B0 7D    ..}
 ADC #1                                 ; B2FC: 69 01       i.
 STA L7F20+&21,X                            ; B2FE: 9D B1 7D    ..}
 ADC #1                                 ; B301: 69 01       i.
 STA L7F20+&22,X                            ; B303: 9D B2 7D    ..}
 ADC #1                                 ; B306: 69 01       i.
 STA L7F20+&23,X                            ; B308: 9D B3 7D    ..}
 ADC #1                                 ; B30B: 69 01       i.
 STA L7F20+&24,X                            ; B30D: 9D B4 7D    ..}
 ADC #1                                 ; B310: 69 01       i.
 STA L7F20+&25,X                            ; B312: 9D B5 7D    ..}
 ADC #1                                 ; B315: 69 01       i.
 STA L7F20+&26,X                            ; B317: 9D B6 7D    ..}
 ADC #1                                 ; B31A: 69 01       i.
 STA L7F20+&27,X                            ; B31C: 9D B7 7D    ..}
 TXA                                    ; B4F9: 8A          .
 CLC                                    ; B4FA: 18          .
 ADC #&28 ; '('                         ; B4FB: 69 28       i(
 TAX                                    ; B4FD: AA          .
 CPX #&C8                               ; B4FE: E0 C8       ..
 BCS CB505                              ; B500: B0 03       ..
 JMP CB41B                              ; B502: 4C 1B B4    L..

.CB505

 LDA #1                                 ; B505: A9 01       ..
 LDX LB004                              ; B507: AE 04 B0    ...
 CPX #&C8                               ; B50A: E0 C8       ..
 BCS CB530                              ; B50C: B0 22       ."
 STA CB072+2,X                            ; B50E: 9D 72 B0    .r.
 STA CB15D+2,X                            ; B511: 9D 5F B1    ._.
 STA CB258+2,X                            ; B514: 9D 58 B2    .X.
 STA CB345+2,X                            ; B517: 9D 45 B3    .E.
 STA CB432+2,X                            ; B51A: 9D 32 B4    .2.
 CPX #&C3                               ; B51D: E0 C3       ..
 BCS CB530                              ; B51F: B0 0F       ..
 STA CB076+1,X                            ; B521: 9D 77 B0    .w.
 STA CB163+1,X                            ; B524: 9D 64 B1    .d.
 STA CB25C+1,X                            ; B527: 9D 5D B2    .].
 STA CB349+1,X                            ; B52A: 9D 4A B3    .J.
 STA CB436+1,X                            ; B52D: 9D 37 B4    .7.

.CB530

 LDX L0095                              ; B530: A6 95       ..
 LDA L3A60,X                            ; B532: BD 60 3A    .`:
 CLC                                    ; B535: 18          .
 ADC L0094                              ; B536: 65 94       e.
 STA L7FE8                              ; B538: 8D E8 7F    ...
 RTS                                    ; B53B: 60          `

 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These bytes appear to be
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ unused
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These values are workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise and have no meaning
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
 EQUB &00, &40, &FF, &FF

\ ******************************************************************************
\
\ Save gma3.bin
\
\ ******************************************************************************

 SAVE "versions/c64/3-assembled-output/gma4.bin", CODE_2%-2, P%, LOAD_2%
