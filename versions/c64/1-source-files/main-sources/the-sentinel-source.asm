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

 COLOUR_RAM = &D800     \ The address of colour RAM for multicolour mode

 CIA1 = &DC00           \ Registers for the CIA1 I/O interface chip, which
                        \ are memory-mapped to the 16 bytes from &DC00 to &DC0F
                        \ (see page 428 of the Programmer's Reference Guide)

 CIA2 = &DD00           \ Registers for the CIA2 I/O interface chip, which
                        \ are memory-mapped to the 16 bytes from &DD00 to &DD0F
                        \ (see page 428 of the Programmer's Reference Guide)

 IRQHandlerSID2 = &FFC2 \ The address of the vector that we use for the second
                        \ SID routine that's called by the interrupt handler

 IRQHandlerSID1 = &FFC5 \ The address of the vector that we use for the first
                        \ SID routine that's called by the interrupt handler

 OSRDCH = &FFE0         \ The address for the BBC Micro's OSRDCH routine, which
                        \ we implement on the Commodore 64 with the HandleOSRDCH
                        \ routine

 OSWRCH = &FFEE         \ The address for the BBC Micro's OSWRCH routine, which
                        \ we implement on the Commodore 64 with the HandleOSWRCH
                        \ routine

 OSBYTE = &FFF4         \ The address for the BBC Micro's OSBYTE routine, which
                        \ we implement on the Commodore 64 with the HandleOSBYTE
                        \ routine

 OSWORD = &FFF1         \ The address for the BBC Micro's OSWORD routine, which
                        \ we implement on the Commodore 64 with the HandleOSWORD
                        \ routine

INCLUDE "library/common/main/workspace/zero_page.asm"
INCLUDE "library/common/main/workspace/stack_variables.asm"
INCLUDE "library/c64/main/workspace/scanner_static.asm"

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

 EQUB &FF, &00, &00, &00, &00, &00, &00, &00    \ These values are workspace
 EQUB &C0, &C0, &C0, &C0, &04, &04, &04, &04    \ noise and have no meaning
 EQUB &00, &00, &00, &64, &00, &00, &00, &FF
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &05, &00, &00, &00, &FF
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &FF, &00, &00, &00, &00, &F0, &00, &0E
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &64, &06, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &90
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00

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
INCLUDE "library/c64/main/workspace/game_character_memory.asm"
INCLUDE "library/c64/main/workspace/game_screen_memory.asm"

\ ******************************************************************************
\
\       Name: L7FE8
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L7FE8

 SKIP 1

INCLUDE "library/c64/main/workspace/tile_corner_angles.asm"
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
\       Name: skipKeyboardCheck
\       Type: Variable
\   Category: Gameplay
\    Summary: Skip keyboard checks in the interrupt handler until we reach the
\             frame number specified in this variable
\
\ ******************************************************************************

.skipKeyboardCheck

 EQUB 0

INCLUDE "library/common/main/subroutine/updateenemytimers.asm"

\ ******************************************************************************
\
\       Name: timerAdjust
\       Type: Variable
\   Category: Gameplay
\    Summary: A tally counter that is used to reduce the rate at which we update
\             the enemy timers in the UpdateEnemyTimers routine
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
\       Name: soundEffectStore
\       Type: Variable
\   Category: Sound
\    Summary: Stores the value of soundEffect in GetPlayerDrain
\
\ ******************************************************************************

.soundEffectStore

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
\       Name: overflowBuffer
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: A flag that stores the type of screen buffer needed when an object
\             is being updated and is wider than the left row buffer
\
\ ******************************************************************************

.overflowBuffer

 EQUB 0

\ ******************************************************************************
\
\       Name: objYawAngleStore
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: Stores the value of objectYawAngle in DrawUpdatedObject
\
\ ******************************************************************************

.objYawAngleStore

 EQUB 0

\ ******************************************************************************
\
\       Name: objYawWidthStore
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: Stores the value of objYawWidth in GetObjVisibility
\
\ ******************************************************************************

.objYawWidthStore

 EQUB 0

\ ******************************************************************************
\
\       Name: objYawOffsetStore
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: Stores the value of objYawOffset in GetObjVisibility
\
\ ******************************************************************************

.objYawOffsetStore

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

INCLUDE "library/c64/main/subroutine/cachetileangles.asm"
INCLUDE "library/c64/main/subroutine/settileviewangles.asm"
INCLUDE "library/c64/main/subroutine/fillrowbuffers.asm"
INCLUDE "library/c64/main/subroutine/fillcolumnbuffers.asm"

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
\   Category: Graphics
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
\   Category: Graphics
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
\   Category: Graphics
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
\   Category: Graphics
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
INCLUDE "library/c64/main/subroutine/entry.asm"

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

INCLUDE "library/c64/main/variable/bbcmicrofont.asm"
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

 EQUB 1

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

INCLUDE "library/c64/main/subroutine/configuremachine.asm"
INCLUDE "library/c64/main/subroutine/updatefont.asm"
INCLUDE "library/c64/main/variable/rightarrow.asm"
INCLUDE "library/c64/main/variable/hyphen.asm"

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
\       Name: chessBoardEndCap
\       Type: Variable
\   Category: Text
\    Summary: A replacement character definition for the vertical bar character
\             in the BBC Micro font at ASCII 124 (&7C)
\
\ ******************************************************************************

.chessBoardEndCap

 EQUB %11110000
 EQUB %11110000
 EQUB %00000000
 EQUB %00000000
 EQUB %00000000
 EQUB %11110000
 EQUB %11110000
 EQUB %00000000

INCLUDE "library/c64/main/subroutine/setscreenaddresses.asm"
INCLUDE "library/c64/main/subroutine/resetcolourram.asm"
INCLUDE "library/c64/main/subroutine/setscreenmemory.asm"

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

 EQUB &00, &55, &AA, &FF

\ ******************************************************************************
\
\       Name: L8A69
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8A69

 EQUB 0

\ ******************************************************************************
\
\       Name: L8A6A
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8A6A

 EQUB 0

\ ******************************************************************************
\
\       Name: HandleOSWRCH
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWRCH

 STA L8CEB              \ ???
 STX L8CEC
 STY L8CED
 LDA L8A69
 BNE C8A7F
 LDA L8CEB
 JMP C8B13

.C8A7F

 INC L8A6A
 CMP #&19
 BNE C8A99
 LDA L8A6A
 CMP #5
 BNE C8A96
 LDA L8CEB
 STA L8CB5
 JMP C8B0B

.C8A96

 JMP C8C85

.C8A99

 CMP #&1F
 BNE C8AB7
 LDA L8A6A
 CMP #2
 BEQ C8AAE
 LDA L8CEB
 ASL A
 STA L8CE5
 JMP C8B10

.C8AAE

 LDA L8CEB
 STA L8CE6
 JMP C8B0B

.C8AB7

 CMP #&12
 BNE C8AF1
 LDA L8A6A
 CMP #1
 BEQ C8B10
 LDX L8CEB
 BPL C8ADE
 TXA
 AND #&7F
 TAX
 LDA L8A65,X
 STA L8CB4
 LDX L8CAF
 CPX #5
 BNE C8AEE
 STA L8CE4
 JMP C8B0B

.C8ADE

 LDA L8A65,X
 STA L8CB3
 LDX L8CAF
 CPX #5
 BNE C8AEE
 STA L8CE3

.C8AEE

 JMP C8B0B

.C8AF1

 CMP #&11
 BNE C8B0B
 LDA L8CEB
 AND #&7F
 TAX
 LDA L8A65,X
 STA L8CB2
 LDX L8CAF
 CPX #4
 BNE C8B0B
 STA L8CE4

.C8B0B

 LDA #0
 STA L8A69

.C8B10

 JMP C8C85

.C8B13

 CMP #&1F
 BEQ C8B23
 CMP #&12
 BEQ C8B23
 CMP #&19
 BEQ C8B23
 CMP #&11
 BNE C8B2E

.C8B23

 STA L8A69
 LDA #0
 STA L8A6A
 JMP C8C85

.C8B2E

 CMP #9
 BNE C8B44
 LDA L8CE5
 CLC
 ADC #2
 CMP #&28
 BCC C8B3E
 LDA #0

.C8B3E

 STA L8CE5
 JMP C8C85

.C8B44

 CMP #8
 BNE C8B62
 DEC L8CE5
 DEC L8CE5
 BPL C8B5F
 DEC L8CE6
 BPL C8B5A
 LDA #&18
 STA L8CE6

.C8B5A

 LDA #&26
 STA L8CE5

.C8B5F

 JMP C8C85

.C8B62

 CMP #&0A
 BNE C8B6C
 JSR PrintLineFeed
 JMP C8C85

.C8B6C

 CMP #&0D
 BNE C8B78
 LDA #0
 STA L8CE5
 JMP C8C85

.C8B78

 CMP #&20
 BCS C8BB2
 CMP #4
 BNE C8B97
 STA L8CAF
 LDA #0
 STA L8CB0
 LDA L8CB2
 STA L8CE4
 LDA L8CB1
 STA L8CE3
 JMP C8C85

.C8B97

 CMP #5
 BNE C8BAF
 STA L8CAF
 LDA #&FF
 STA L8CB0
 LDA L8CB4
 STA L8CE4
 LDA L8CB3
 STA L8CE3

.C8BAF

 JMP C8C85

.C8BB2

 CMP #&7F
 BNE C8BD5
 LDA #8
 JSR HandleOSWRCH
 LDA L8CB0
 PHA
 LDA #0
 STA L8CB0
 LDA #&20
 JSR HandleOSWRCH
 PLA
 STA L8CB0
 LDA #8
 JSR HandleOSWRCH
 JMP C8C85

.C8BD5

 CMP #&80
 BCC C8BDC
 JMP C8C85

.C8BDC

 STA L00F0
 LDA #0
 ASL L00F0
 ROL A
 ASL L00F0
 ROL A
 ASL L00F0
 ROL A
 CLC
 ADC #&80
 STA &00F1
 LDA L8CE6
 ASL A
 ASL A
 CLC
 ADC L8CE6
 STA L8CE7
 LDA #0
 ASL L8CE7
 ROL A
 ASL L8CE7
 ROL A
 ASL L8CE7
 ROL A
 STA L8CE8
 LDA L8CE7
 CLC
 ADC L8CE5
 STA L8CE1
 STA osword10Block
 LDA L8CE8
 ADC #0
 STA L8CE2
 ADC #&CC
 STA osword10Block+1
 LDA L8CE2
 ASL L8CE1
 ROL A
 ASL L8CE1
 ROL A
 ASL L8CE1
 ROL A
 CLC
 ADC #&E0
 STA L00F4+1
 LDA L8CE1
 STA L00F4
 LDY #7
 BIT L8CB5
 BPL C8C46
 INC L00F4
 DEY

.C8C46

 LDA (L00F0),Y
 LSR A
 LSR A
 LSR A
 LSR A
 TAX
 JSR PrintCharacterHalf
 DEY
 BPL C8C46
 LDA L00F4
 CLC
 ADC #8
 STA L00F4
 LDA L00F4+1
 ADC #0
 STA L00F4+1
 LDY #7
 BIT L8CB5
 BPL C8C68
 DEY

.C8C68

 LDA (L00F0),Y
 AND #&0F
 TAX
 JSR PrintCharacterHalf
 DEY
 BPL C8C68
 LDA L8CE5
 CLC
 ADC #2
 CMP #&28
 BCC C8C82
 JSR PrintLineFeed
 LDA #0

.C8C82

 STA L8CE5

.C8C85

 LDA L8CEB
 LDX L8CEC
 LDY L8CED
 RTS

\ ******************************************************************************
\
\       Name: PrintLineFeed
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.PrintLineFeed

 LDA L8CE6              \ ???
 CLC
 ADC #1
 CMP #&19
 BCC C8C9B
 LDA #0

.C8C9B

 STA L8CE6
 RTS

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
\       Name: PrintCharacterHalf
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.PrintCharacterHalf

 LDA L8C9F,X            \ ???
 STA L8CEE
 EOR #&FF
 STA L8CE8
 AND (L00F4),Y
 AND L8CB0
 STA L8CE7
 LDA L8CE8
 AND L8CE4
 ORA L8CE7
 STA L8CE7
 LDA L8CEE
 AND L8CE3
 ORA L8CE7
 STA (L00F4),Y
 RTS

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

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CEF
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CEF

 EQUB 0

\ ******************************************************************************
\
\       Name: L8CF0
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CF0

 EQUB 0, 0, 2, 5, 7, 6, 4, 3, 1

\ ******************************************************************************
\
\       Name: ScanForSpecificKey
\       Type: Subroutine
\   Category: Keyboard
\    Summary: Scan the keyboard for a specific key press
\
\ ------------------------------------------------------------------------------
\
\ The Commodore 64 keyboard matrix is exposed to our code via port A on the CIA1
\ interface chip, through the memory-mapped locations CIA1 registers &00 and
\ &01. To read a key, you first set the column to scan by writing to CIA1
\ register &00, and the details of any key that is bring pressed in that column
\ are returned in CIA1 register &01.
\
\ The keyboard matrix layout can be seen at https://sta.c64.org/cbm64kbdlay.html
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   X                   The number of the key to scan for, taken from the
\                       gameKeys table, which contains key numbers in this
\                       format:
\
\                         * Bits 0-2 = column number on the keyboard matrix
\
\                         * Bits 3-5 = row number on the keyboard matrix
\                       
\ ------------------------------------------------------------------------------
\
\ Returns:
\
\   X                   The result of the scan:
\
\                         * 0 if the key is not being pressed
\
\                         * &FF if the key is being pressed
\
\ ******************************************************************************

.ScanForSpecificKey

 SEI                    \ Disable interrupts while we scan the keyboard

 LDA #%11111111         \ Set all eight bits in the CIA1 port A data direction
 STA CIA1+&02           \ register in CIA1 register &02 so that all eight bits
                        \ in port A can be read and written

 LDA #%00000000         \ Clear all eight bits in the CIA1 port B data direction
 STA CIA1+&03           \ register in CIA1 register &03 so that all eight bits
                        \ in port B are read-only

                        \ We can check whether anything is being pressed in a
                        \ particular column in the keyboard matrix by clearing
                        \ the corresponding bit in CIA1 register &00

 TXA                    \ Set Y to bits 0-2 of the key number in X, which
 AND #%00000111         \ contain the column number of the key within the
 TAY                    \ keyboard matrix

 LDA keyboardMask,Y     \ Use the lookup table at keyboardMask to convert the
                        \ column numbers into a byte with the corresponding bit
                        \ set (so column 0 sets bit 0, column 1 sets bit 1 and
                        \ so on)

 EOR #%11111111         \ We scan a particular column in the keyboard matrix by
                        \ clearing the corresponding bit in CIA1 register &00,
                        \ so we invert the byte in A to set all bits apart from
                        \ the column bit

 STA CIA1+&00           \ Set CIA1 register &00 so we scan the specified column
                        \ in the keyboard matrix

                        \ We now fetch the results of the column scan in CIA1
                        \ register &01, and check whether a key is being pressed
                        \ in the relevant row for the key we are checking, in
                        \ which case the corresponding bit in the result will be
                        \ clear

 TXA                    \ Set Y to bits 3-5 of the key number in X, which
 LSR A                  \ contain the row number of the key within the keyboard
 LSR A                  \ matrix (bits 6 and 7 of the key number are always
 LSR A                  \ clear
 TAY

 LDX #0                 \ Set X = 0 to return from the subroutine if the key is
                        \ not being pressed

 LDA CIA1+&01           \ Read CIA register &01 to see whether any keys are
                        \ being pressed in the column we specified in CIA1
                        \ register &00

 EOR #%11111111         \ CIA1 register &01 will return a clear bit if a key is
                        \ being pressed, so this flips A around to contain a set
                        \ bit for a key press

 AND keyboardMask,Y     \ Use the lookup table at keyboardMask to fetch a byte
                        \ with a set bit in the keyboard row given in Y, and
                        \ AND it with the flipped result from CIA1 register &01
                        \
                        \ If a key is being pressed in the correct row for the
                        \ key we are checking, then A will have that bit set and
                        \ so will the byte we fetched from keyboardMask, so the
                        \ result will be non-zero
                        \
                        \ If a key is not being pressed in the correct row for
                        \ the key we are checking, then A will not have that bit
                        \ set and the result of the AND will be zero

 BEQ skey1              \ If the result is zero, then the key is not being
                        \ pressed, so skip the following instruction to return
                        \ X = 0 from the subroutine

 DEX                    \ The key is being pressed, so decrement X to &FF to
                        \ return X = &FF from the subroutine

.skey1

 CLI                    \ Enable interrupts again

 RTS                    \ Return from the subroutine

\ ******************************************************************************
\
\       Name: keyboardMask
\       Type: Variable
\   Category: Keyboard
\    Summary: A lookup table to convert a keyboard matrix column or row number
\             into a byte with the corresponding bit set
\
\ ******************************************************************************

.keyboardMask

 EQUB %00000001
 EQUB %00000010
 EQUB %00000100
 EQUB %00001000
 EQUB %00010000
 EQUB %00100000
 EQUB %01000000
 EQUB %10000000

\ ******************************************************************************
\
\       Name: HandleOSRDCH
\       Type: Subroutine
\   Category: Keyboard
\    Summary: ???
\
\ ******************************************************************************

.HandleOSRDCH

 STX L8CEC              \ ???
 STY L8CED

.loop_C8D32

 LDX L8CF0
 JSR ScanForSpecificKey
 BMI loop_C8D32

.C8D3A

 LDA #0
 STA L8CEF
 LDX #&39
 JSR ScanForSpecificKey
 BMI C8D52
 LDX #&26
 JSR ScanForSpecificKey
 BMI C8D52
 LDA #&40
 STA L8CEF

.C8D52

 LDX #&3F

.loop_C8D54

 STX L8CE7
 CPX #&39
 BEQ C8D64
 CPX #&26
 BEQ C8D64
 JSR ScanForSpecificKey
 BMI C8D6C

.C8D64

 LDX L8CE7
 DEX
 BPL loop_C8D54
 BMI C8D3A

.C8D6C

 LDA L8CE7
 STA L8CF0
 ORA L8CEF
 TAX
 LDA L8FB3,X
 LDX L8CEC
 LDY L8CED
 CLC
 RTS

\ ******************************************************************************
\
\       Name: HandleOSWORD
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWORD

 CMP #10                \ ???
 BEQ HandleOSWORD10
 CMP #7
 BEQ HandleOSWORD7
 RTS

\ ******************************************************************************
\
\       Name: HandleOSWORD10
\       Type: Subroutine
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWORD10

 STY osword10Block+1    \ ???
 STX osword10Block
 LDY #0
 LDA (osword10Block),Y
 STA L00F0
 LDA #0
 ASL L00F0
 ROL A
 ASL L00F0
 ROL A
 ASL L00F0
 ROL A
 CLC
 ADC #&80
 STA L00F0+1
 INC osword10Block
 BNE C8DAA
 INC osword10Block+1

.C8DAA

 LDY #7

.loop_C8DAC

 LDA (L00F0),Y
 STA (osword10Block),Y
 DEY
 BPL loop_C8DAC
 RTS

\ ******************************************************************************
\
\       Name: HandleOSWORD7
\       Type: Subroutine
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.HandleOSWORD7

 STX osword7Block       \ ???
 STY osword7Block+1
 LDY #0
 LDA (osword7Block),Y
 TAX
 STA L8E83
 LDA #&80
 STA L8E96,X
 STA L8E86,X
 LDA L8EBB,X
 TAX
 LDY #1
 LDA (osword7Block),Y
 AND #&FE
 STA SID+&04,X
 LDY #2
 LDA (osword7Block),Y
 STA SID+&05,X
 LDY #3
 LDA (osword7Block),Y
 STA SID+&06,X
 LDA #0
 STA SID+&02,X
 LDY #5
 LDA (osword7Block),Y
 STA L8E82
 AND #&0F
 STA SID+&03,X
 LDY #4
 LDA (osword7Block),Y
 TAY
 LDA voiceFrequencyLo,Y
 STA L8E80
 LDA voiceFrequencyHi,Y
 BIT L8E82
 BPL C8E1A
 PHA
 LDA L8E82
 LSR A
 LSR A
 LSR A
 LSR A
 AND #7
 TAY
 PLA

.loop_C8E13

 LSR A
 ROR L8E80
 DEY
 BPL loop_C8E13

.C8E1A

 STA SID+&01,X          \ Set SID register &01 (high byte of the frequency)
 LDA L8E80
 STA SID+&00,X          \ Set SID register &00 (low byte of the frequency)
 LDY #1
 LDA (osword7Block),Y
 STA SID+&04,X
 LDX L8E83
 LDY #1
 LDA (osword7Block),Y
 AND #&FE
 STA L8EA2,X
 LDY #4
 LDA (osword7Block),Y
 STA L8E8A,X
 LDY #3
 LDA (osword7Block),Y
 AND #&0F
 TAY
 LDA L8EC1,Y
 STA L8E8E,X
 LDY #7
 LDA (osword7Block),Y
 TAY
 BMI C8E78
 LDA #0
 STA L8E9A,X
 STA L8E9E,X
 LDA #7
 STA L8E84
 LDA L8EBE,X
 TAX

.loop_C8E62

 LDA LAC40,Y
 STA L8EA6,X
 INX
 INY
 DEC L8E84
 BNE loop_C8E62
 LDX L8E83
 LDA L8EBE,X
 STA L8E96,X

.C8E78

 LDY #6
 LDA (osword7Block),Y
 STA L8E86,X
 RTS

\ ******************************************************************************
\
\       Name: L8E80
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E80

 EQUB 0, 0

\ ******************************************************************************
\
\       Name: L8E82
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E82

 EQUB 0

\ ******************************************************************************
\
\       Name: L8E83
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E83

 EQUB 0

\ ******************************************************************************
\
\       Name: L8E84
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8E84

 EQUB 0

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

 EQUB 0, 0, 0, 0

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

 LDX #2                 \ ???

.C8ED3

 LDA L8E86,X
 BEQ C8EEE
 BMI C8F08
 DEC L8E86,X
 BNE C8F08
 LDY L8EBB,X
 LDA L8EA2,X
 STA SID+&04,Y
 LDA L8E8E,X
 STA L8E92,X

.C8EEE

 LDA L8E92,X
 BEQ C8F08
 DEC L8E92,X
 BNE C8F08
 LDA #&80
 STA L8E96,X
 LDY L8EBB,X
 LDA #0
 STA SID+&06,Y
 STA SID+&04,Y

.C8F08

 DEX
 BPL C8ED3
 RTS

\ ******************************************************************************
\
\       Name: HandleSID1
\       Type: Subroutine
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.HandleSID1

 LDX #2                 \ ???
 STA L8E85

.C8F11

 LDY L8E96,X
 BMI C8F6D
 LDA L8EA6,Y
 AND L8E85
 BEQ C8F6D
 DEC L8E9A,X
 BMI C8F37
 BNE C8F49

.C8F25

 LDA L8E9E,X
 CLC
 ADC #1
 CMP #3
 BCC C8F39
 LDY L8E96,X
 LDA L8EA6,Y
 BMI C8F71

.C8F37

 LDA #0

.C8F39

 STA L8E9E,X
 CLC
 ADC L8E96,X
 TAY
 LDA L8EAA,Y
 STA L8E9A,X
 BEQ C8F25

.C8F49

 LDA L8E9E,X
 CLC
 ADC L8E96,X
 TAY
 LDA L8EA6+1,Y
 CLC
 ADC L8E8A,X
 STA L8E8A,X
 TAY
 LDA voiceFrequencyLo,Y
 PHA
 LDA voiceFrequencyHi,Y
 LDY L8EBB,X
 STA SID+&01,Y          \ Set SID register &01 (high byte of the frequency)
 PLA

 STA SID+&00,Y          \ Set SID register &00 (low byte of the frequency)

.C8F6D

 DEX
 BPL C8F11
 RTS

.C8F71

 LDA #&80
 STA L8E96,X
 BNE C8F6D

\ ******************************************************************************
\
\       Name: HandleOSBYTE
\       Type: Subroutine
\   Category: Sound
\    Summary: Implement the BBC Micro's OSBYTE call
\
\ ******************************************************************************

.HandleOSBYTE

 CMP #&81               \ ???
 BEQ HandleOSBYTE129
 CMP #21
 BEQ HandleOSBYTE21
 RTS

\ ******************************************************************************
\
\       Name: HandleOSBYTE21
\       Type: Subroutine
\   Category: Sound
\    Summary: Implement OSBYTE 21, which makes a sound ????
\
\ ******************************************************************************

.HandleOSBYTE21

 LDY L8EBB,X            \ ???
 LDA #&80
 STA L8E96,X
 STA L8E86,X
 LDA #0
 STA SID+&06,Y
 STA SID+&04,Y
 RTS

\ ******************************************************************************
\
\       Name: HandleOSBYTE129
\       Type: Subroutine
\   Category: Keyboard
\    Summary: Implement OSBYTE 129, which scans the keyboard for a specific key
\             press
\
\ ******************************************************************************

.HandleOSBYTE129

 JMP ScanForSpecificKey \ Jump to ScanForSpecificKey to scan the keyboard for a
                        \ specific key press, returning from the subroutine
                        \ using a tail call

INCLUDE "library/c64/main/subroutine/ignorenmis.asm"
INCLUDE "library/c64/main/subroutine/ignoreirqs.asm"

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
\       Name: voiceFrequencyLo
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.voiceFrequencyLo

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
\       Name: voiceFrequencyHi
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.voiceFrequencyHi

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
\    Summary: Draw 27 randomly positioned dots on the screen in colour 1 (black)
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

 JSR GetRandomNumber    \ ???
 AND #&0F
 CLC
 ADC L94CF
 CMP #&18
 BCC C9473
 SBC #&18

.C9473

 STA L94CF
 CLC
 ADC yScreenOffset
 CMP #&19
 BCC C947F
 SBC #&19

.C947F

 TAX
 LDA randomGenerator+1
 AND #&3F
 CLC
 ADC L94D0
 BCS C948F
 CMP #&50
 BCC C9491

.C948F

 SBC #&50

.C9491

 STA L94D0
 CLC
 ADC L3A00,X
 STA screenAddr
 STA L00A1
 LDA L3A20,X
 ADC #0
 STA screenAddr+1
 CLC
 ADC L3A40,X
 STA L00A1+1
 LDA randomGenerator+2
 ASL A
 ROL A
 ROL A
 AND #3
 TAX
 LDY #&F0

.loop_C94B4

 LDA (screenAddr),Y
 AND clearPixelMask,X
 ORA pixelByteColour1,X
 STA (screenAddr),Y
 STA (L00A1),Y
 TYA
 SEC
 SBC #&50
 TAY
 CPY #&B0
 BNE loop_C94B4
 DEC dotCounter
 BNE C9464
 RTS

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
\    Summary: The raster line of the start of the next screen strip, as we work
\             through the strips in reverse numerical order (4, 3, 2, 1, 0)
\
\ ******************************************************************************

.screenStripLine

 EQUB 53                \ Screen strip 4 starts at raster line 53

 EQUB 213               \ Screen strip 0 starts at raster line 213

 EQUB 173               \ Screen strip 1 starts at raster line 173

 EQUB 133               \ Screen strip 2 starts at raster line 133

 EQUB 93                \ Screen strip 3 starts at raster line 93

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
                        \     at &6000 to &67FF, i.e. characterStrip0)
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
                        \     at &5800 to &5FFF, i.e. characterStrip1)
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
                        \     at &5000 to &57FF, i.e. characterStrip2)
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
                        \     at &4800 to &4FFF, i.e. characterStrip4)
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
                        \     at &4000 to &47FF, i.e. characterStrip5)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

\ ******************************************************************************
\
\       Name: L9593
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L9593

 EQUB 2

\ ******************************************************************************
\
\       Name: L9594
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L9594

 EQUB 0, 0

\ ******************************************************************************
\
\       Name: sub_C9596
\       Type: Subroutine
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.sub_C9596

 LDX #0                 \ ???
 LDA yScreenOffset
 ASL A
 ASL A
 ASL A
 EOR #&FF
 SEC
 ADC #&FD
 JMP C95AE

.C95A5

 BPL C95A9
 LDX #4

.C95A9

 CLC
 ADC #40
 BCS C95B2

.C95AE

 CMP #251
 BCC C95B4

.C95B2

 SBC #200

.C95B4

 CMP #&33
 BCS C95BA
 ADC #200

.C95BA

 STA screenStripLine,X
 CMP #91
 BCS C95C4
 STX L9594

.C95C4

 DEX
 BNE C95A5
 LDX L9594

 STX screenStrip        \ Update screenStrip with the number of the screen strip
                        \ we are about to draw

 LDA screenStripLine,X  \ Set VIC register &12 to the X-th entry from the table
 STA VIC+&12            \ at screenStripLine, which contains the raster line for
                        \ the next strip line (i.e. the next strip line down the
                        \ screen, which has a strip lower number as we are
                        \ working through them in reverse numerical order)

 LDA VIC+&11            \ Clear bit 7 of VIC register &11 to set the raster
 AND #%01111111         \ interrupt to be generated at the scan line we just set
 STA VIC+&11            \ in VIC register &12, so that it is generated at the
                        \ start of the next screen strip

 LDA screenStripAddr,X  \ Set VIC register &18 to the X-th entry from the table
 STA VIC+&18            \ at screenStripAddr, which sets the addresses of
                        \ character memory for the strip we are about to draw,
                        \ as follows:
                        \
                        \   * When drawing strip 4 at the top of the screen,
                        \     character memory is at offset &0000 to &07FF,
                        \     which is &4000 to &47FF within VIC-II bank 1
                        \
                        \   * When drawing strip 3 further down the screen,
                        \     character memory is at offset &0800 to &0FFF,
                        \     which is &4800 to &4FFF within VIC-II bank 1
                        \
                        \   * When drawing strip 2 in the middle of the screen,
                        \     character memory is at offset &1000 to &17FF,
                        \     which is &5000 to &57FF within VIC-II bank 1
                        \
                        \   * When drawing strip 1 further down the screen,
                        \     character memory is at offset &1800 to &1FFF,
                        \     which is &5800 to &5FFF within VIC-II bank 1
                        \
                        \   * When drawing strip 0 at the bottom of the screen,
                        \     character memory is at offset &2000 to &27FF,
                        \     which is &6000 to &67FF within VIC-II bank 1
                        \
                        \ Screen memory remains at offset &3C00 to &3FFF
                        \ throughout the drawing process (i.e. &7C00 to &7FFF
                        \ within VIC-II bank 1

 TXA                    \ Set A = X + 2
 CLC                    \
 ADC #2                 \ So A iterates through the range 6, 5, 4, 3, 2 as the
                        \ strips are drawn from top to bottom

 CMP #5                 \ If A < 5 then skip the following instruction
 BCC C95EB

 SBC #5                 \ Set A = A - 5
                        \
                        \ So A iterates through the range 1, 0, 4, 3, 2 as the
                        \ strips are drawn from top to bottom
                        \
                        \ The subtraction works because we know the C flag is
                        \ set

.C95EB

 STA L9593              \ Store the value of A in L9593

 RTS                    \ Return from the subroutine

INCLUDE "library/common/main/subroutine/irqhandler.asm"

\ ******************************************************************************
\
\       Name: L96BA
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L96BA

 EQUB &F8, 8, 8, &F8

\ ******************************************************************************
\
\       Name: L96BE
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.L96BE

 EQUB &FF, 0

\ ******************************************************************************
\
\       Name: sub_C96C0
\       Type: Subroutine
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.sub_C96C0

 LDY lastPanKeyPressed  \ ???
 CPY #2
 BCS C970C
 LDA xScreenOffset
 CLC
 ADC updateOffsetHi,Y
 BPL C96D2
 LDA #&27
 BNE C96D8

.C96D2

 CMP #&28
 BCC C96D8
 LDA #0

.C96D8

 STA xScreenOffset
 CLC
 ADC updateOffsetLo,Y
 CMP #&28
 BCC C96E4
 SBC #&28

.C96E4

 STA L0096
 LDA yScreenOffset
 STA L0097
 BIT sightsAreVisible
 BPL C9709
 SEI
 LDA VIC+&00
 CLC
 ADC L96BA,Y
 STA VIC+&00
 LDA VIC+&10
 ADC L96BE,Y
 STA VIC+&10
 CLI
 LDA xSights
 STA xSightsSprite

.C9709

 JMP C9744

.C970C

 LDA yScreenOffset
 CLC
 ADC updateOffsetHi,Y
 BPL C9718
 LDA #&18
 BNE C971E

.C9718

 CMP #&19
 BCC C971E
 LDA #0

.C971E

 STA yScreenOffset
 CLC
 ADC updateOffsetLo,Y
 CMP #&19
 BCC C972A
 SBC #&19

.C972A

 STA L0097
 LDA xScreenOffset
 STA L0096
 BIT sightsAreVisible
 BPL C9744
 LDA VIC+&01
 CLC
 ADC L96BA,Y
 STA VIC+&01
 LDA ySights
 STA ySightsSprite

.C9744

 DEC scrollCounter
 RTS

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

 LDA L0096              \ ???
 ASL A
 ASL A
 ASL A
 STA L0092
 LDA #0
 ROL A
 STA L0093
 LDX L0097
 LDA #&18
 STA L0098

.C9777

 LDA L3A00,X
 CLC
 ADC L0092
 STA toAddr
 LDA L3A20,X
 ADC L0093
 STA toAddr+1
 JSR ShowBufferBlock
 LDA L3A40,X
 BEQ C979E
 CLC
 ADC toAddr+1
 STA toAddr+1
 JSR ShowBufferBlock
 LDA toAddr+1
 SEC
 SBC L3A40,X
 STA toAddr+1

.C979E

 LDA fromAddr
 CLC
 ADC #&40
 STA fromAddr
 LDA fromAddr+1
 ADC #1
 STA fromAddr+1
 INX
 CPX #&19
 BCC C97B2
 LDX #0

.C97B2

 DEC L0098
 BNE C9777
 RTS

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

 LDA L0096              \ ???
 ASL A
 ASL A
 ASL A
 STA L0092
 LDA #0
 ROL A
 STA L0093
 LDX L0097
 LDY #0
 LDA L3A00,X
 CLC
 ADC L0092
 STA toAddr
 LDA L3A20,X
 ADC L0093
 STA toAddr+1
 LDA L3A40,X
 BNE C97F9
 LDA #&28
 SEC
 SBC L0096
 TAX
 JSR ShowBufferBlocks
 LDX L0096
 BEQ return_40
 LDA toAddr
 SEC
 SBC #&40
 STA toAddr
 LDA toAddr+1
 SBC #1
 STA toAddr+1
 JSR ShowBufferBlocks

.return_40

 RTS

.C97F9

 STA L982B
 CLC
 ADC toAddr+1
 STA toAddr2+1
 LDA toAddr
 STA toAddr2
 LDA #&28
 SEC
 SBC L0096
 TAX
 JSR ShowBufferBlocksx2
 LDX L0096
 BEQ return_41
 LDA toAddr
 SEC
 SBC #&40
 STA toAddr
 STA toAddr2
 LDA toAddr+1
 SBC #1
 STA toAddr+1
 CLC
 ADC L982B
 STA toAddr2+1
 JSR ShowBufferBlocksx2

.return_41

 RTS

\ ******************************************************************************
\
\       Name: L982B
\       Type: Variable
\   Category: Screen buffer
\    Summary: ???
\
\ ******************************************************************************

.L982B

 EQUB 0

\ ******************************************************************************
\
\       Name: ShowBufferBlocksx2
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: ???
\
\ ******************************************************************************

.ShowBufferBlocksx2

 LDA (fromAddr),Y       \ ???
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 STA (toAddr2),Y
 INY
 BNE C986C
 INC fromAddr+1
 INC toAddr+1
 INC toAddr2+1

.C986C

 DEX
 BNE ShowBufferBlocksx2
 RTS

\ ******************************************************************************
\
\       Name: ShowBufferBlocks
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: ???
\
\ ******************************************************************************

.ShowBufferBlocks

 LDA (fromAddr),Y       \ ???
 STA (toAddr),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 INY
 LDA (fromAddr),Y
 STA (toAddr),Y
 INY
 BNE C989E
 INC fromAddr+1
 INC toAddr+1

.C989E

 DEX
 BNE ShowBufferBlocks
 RTS

INCLUDE "library/common/main/subroutine/showbufferblock.asm"

\ ******************************************************************************
\
\       Name: sub_C98CC
\       Type: Subroutine
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.sub_C98CC

 LDA #0                 \ ???
 STA L0096
 STA L0097

 STA xScreenOffset      \ Zero the screen offsets to reset the scrolling
 STA yScreenOffset      \ position of the main game screen so the top-left
                        \ corner of screen memory matches the first character
                        \ definition in character memory

 JSR sub_C9596          \ ???

 LDA #6                 \ Set VIC register &27 to set the colour for sprite 0 to
 STA VIC+&27            \ colour 6 (blue)

 STA VIC+&25            \ Set VIC register &25 to set sprite extra colour 1 to
                        \ colour 6 (blue)

 JSR InitialiseSights   \ Initialise the variables used to manage the sights, so
                        \ the sights appear in the middle of the screen

 JSR DrawSights         \ Draw the sights on the screen

.loop_C98E7

 LDA #25                \ Set X = L0097 + 25
 CLC
 ADC L0097
 TAX

 LDA screenRowAddrLo,X
 STA fromAddr
 LDA screenRowAddrHi,X
 STA fromAddr+1

 JSR ShowBufferRow      \ Call ShowBufferRow to copy the contents of the screen
                        \ buffer into screen memory

 INC L0097

 LDX L0097
 CPX #25
 BNE loop_C98E7

 LDX #79

.loop_C9904

 LDA iconData,X
 STA characterStrip4+240*8,X      \ Character 240 definition in strip 4 character set
 STA characterStrip3+240*8,X      \ Character 240 definition in strip 3 character set
 STA characterStrip2+240*8,X      \ Character 240 definition in strip 2 character set
 STA characterStrip1+240*8,X      \ Character 240 definition in strip 1 character set
 STA characterStrip0+240*8,X      \ Character 240 definition in strip 0 character set
 DEX
 BPL loop_C9904

 JSR RemoveSights       \ Remove the sights from the screen

 LDA #1                 \ Set VIC register &27 to set the colour for sprite 0 to
 STA VIC+&27            \ colour 1 (white)

 LDA #0                 \ Set VIC register &25 to set sprite extra colour 1 to
 STA VIC+&25            \ colour 0 (black)

 RTS                    \ Return from the subroutine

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

 LDA doNotDrawSights    \ ???
 BMI return_43
 LDA #&F9
 SEC
 SBC ySightsSprite
 STA VIC+&01
 LDA #0
 STA L9A30
 LDA xSightsSprite
 ASL A
 ROL L9A30
 CLC
 ADC #&0E
 STA VIC+&00
 LDA L9A30
 ADC #0
 STA L9A30
 LDA VIC+&10
 AND #&FE
 ORA L9A30
 STA VIC+&10
 LDA VIC+&15
 ORA #1
 STA VIC+&15

.return_43

 RTS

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

 LDA VIC+&15            \ ???
 AND #&FE
 STA VIC+&15
 RTS

INCLUDE "library/common/main/variable/sightsmoveaddrlo.asm"
INCLUDE "library/common/main/variable/sightsmoveaddrhi.asm"
INCLUDE "library/c64/main/subroutine/setscreenmode.asm"
INCLUDE "library/c64/main/subroutine/resetgamescreen.asm"
INCLUDE "library/c64/main/subroutine/setcolourram.asm"
INCLUDE "library/c64/main/variable/screenmode.asm"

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
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.LB000

 EQUB &00, &06, &12, &0C

\ ******************************************************************************
\
\       Name: LB004
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.LB004

 EQUB 0

\ ******************************************************************************
\
\       Name: LB005
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.LB005

 EQUB 0      

\ ******************************************************************************
\
\       Name: ScrollCharacters
\       Type: Subroutine
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.ScrollCharacters

 LDA xScreenOffset      \ ???
 ASL A
 ASL A
 ADC xScreenOffset
 EOR #&FF
 SEC
 ADC #&C8
 TAX
 STX LB004
 CPX #&C8
 BCS CB03F
 LDA #&D9
 STA CB072+2,X
 STA CB15D+2,X
 STA CB258+2,X
 STA CB345+2,X
 STA CB432+2,X
 CPX #&C3
 BCS CB03F
 LDA #0
 STA CB076+1,X
 STA CB163+1,X
 STA CB25C+1,X
 STA CB349+1,X
 STA CB436+1,X

.CB03F

 LDY lastPanKeyPressed
 LDA LB000,Y
 STA CB05B+1
 STA CB148+1
 STA CB241+1
 STA CB32E+1
 STA CB41B+1
 LDX #&28
 LDY L7FE8
 NOP
 NOP
 CLC

.CB05B

 BCC CB073

 LDA screenStrip4+&01,X
 JMP CB073

 LDA screenStrip4+&27,X
 JMP CB073

 LDA screenStrip4+&28,X
 JMP CB073

 TYA

.CB072

 LDY screenStrip4,X

.CB073

 STA screenStrip4,X

.CB076

 ADC #1
 STA screenStrip4+&01,X
 ADC #1
 STA screenStrip4+&02,X
 ADC #1
 STA screenStrip4+&03,X
 ADC #1
 STA screenStrip4+&04,X
 ADC #1
 STA screenStrip4+&05,X
 ADC #1
 STA screenStrip4+&06,X
 ADC #1
 STA screenStrip4+&07,X
 ADC #1
 STA screenStrip4+&08,X
 ADC #1
 STA screenStrip4+&09,X
 ADC #1
 STA screenStrip4+&0A,X
 ADC #1
 STA screenStrip4+&0B,X
 ADC #1
 STA screenStrip4+&0C,X
 ADC #1
 STA screenStrip4+&0D,X
 ADC #1
 STA screenStrip4+&0E,X
 ADC #1
 STA screenStrip4+&0F,X
 ADC #1
 STA screenStrip4+&10,X
 ADC #1
 STA screenStrip4+&11,X
 ADC #1
 STA screenStrip4+&12,X
 ADC #1
 STA screenStrip4+&13,X
 ADC #1
 STA screenStrip4+&14,X
 ADC #1
 STA screenStrip4+&15,X
 ADC #1
 STA screenStrip4+&16,X
 ADC #1
 STA screenStrip4+&17,X
 ADC #1
 STA screenStrip4+&18,X
 ADC #1
 STA screenStrip4+&19,X
 ADC #1
 STA screenStrip4+&1A,X
 ADC #1
 STA screenStrip4+&1B,X
 ADC #1
 STA screenStrip4+&1C,X
 ADC #1
 STA screenStrip4+&1D,X
 ADC #1
 STA screenStrip4+&1E,X
 ADC #1
 STA screenStrip4+&1F,X
 ADC #1
 STA screenStrip4+&20,X
 ADC #1
 STA screenStrip4+&21,X
 ADC #1
 STA screenStrip4+&22,X
 ADC #1
 STA screenStrip4+&23,X
 ADC #1
 STA screenStrip4+&24,X
 ADC #1
 STA screenStrip4+&25,X
 ADC #1
 STA screenStrip4+&26,X
 ADC #1
 STA screenStrip4+&27,X
 TXA
 CLC
 ADC #&28
 TAX
 CPX #&C8
 BCS CB145
 JMP CB05B

.CB145

 LDX #0
 CLC

.CB148

 BCC CB160
 LDA screenStrip3+&01,X
 JMP CB160

 LDA screenStrip3+&27,X
 JMP CB160

 LDA screenStrip3+&28,X
 JMP CB160

 TYA

.CB15D

 LDY screenStrip3+&00,X

.CB160

 STA screenStrip3+&00,X

.CB163

 ADC #1
 STA screenStrip3+&01,X
 ADC #1
 STA screenStrip3+&02,X
 ADC #1
 STA screenStrip3+&03,X
 ADC #1
 STA screenStrip3+&04,X
 ADC #1
 STA screenStrip3+&05,X
 ADC #1
 STA screenStrip3+&06,X
 ADC #1
 STA screenStrip3+&07,X
 ADC #1
 STA screenStrip3+&08,X
 ADC #1
 STA screenStrip3+&09,X
 ADC #1
 STA screenStrip3+&0A,X
 ADC #1
 STA screenStrip3+&0B,X
 ADC #1
 STA screenStrip3+&0C,X
 ADC #1
 STA screenStrip3+&0D,X
 ADC #1
 STA screenStrip3+&0E,X
 ADC #1
 STA screenStrip3+&0F,X
 ADC #1
 STA screenStrip3+&10,X
 ADC #1
 STA screenStrip3+&11,X
 ADC #1
 STA screenStrip3+&12,X
 ADC #1
 STA screenStrip3+&13,X
 ADC #1
 STA screenStrip3+&14,X
 ADC #1
 STA screenStrip3+&15,X
 ADC #1
 STA screenStrip3+&16,X
 ADC #1
 STA screenStrip3+&17,X
 ADC #1
 STA screenStrip3+&18,X
 ADC #1
 STA screenStrip3+&19,X
 ADC #1
 STA screenStrip3+&1A,X
 ADC #1
 STA screenStrip3+&1B,X
 ADC #1
 STA screenStrip3+&1C,X
 ADC #1
 STA screenStrip3+&1D,X
 ADC #1
 STA screenStrip3+&1E,X
 ADC #1
 STA screenStrip3+&1F,X
 ADC #1
 STA screenStrip3+&20,X
 ADC #1
 STA screenStrip3+&21,X
 ADC #1
 STA screenStrip3+&22,X
 ADC #1
 STA screenStrip3+&23,X
 ADC #1
 STA screenStrip3+&24,X
 ADC #1
 STA screenStrip3+&25,X
 ADC #1
 STA screenStrip3+&26,X
 ADC #1
 STA screenStrip3+&27,X
 TXA
 CLC
 ADC #&28
 TAX
 CPX #&C8
 BCS CB232
 JMP CB148

.CB232

 STY LB005
 JSR ShowScreenBuffer-2
 JSR sub_C9596
 LDY LB005
 LDX #0
 CLC

.CB241

 BCC CB259
 LDA screenStrip2+&01,X
 JMP CB259

 LDA screenStrip2+&27,X
 JMP CB259

 LDA screenStrip2+&28,X
 JMP CB259

 TYA

.CB258

 LDY screenStrip2,X

.CB259

 STA screenStrip2,X

.CB25C

 ADC #1
 STA screenStrip2+&01,X
 ADC #1
 STA screenStrip2+&02,X
 ADC #1
 STA screenStrip2+&03,X
 ADC #1
 STA screenStrip2+&04,X
 ADC #1
 STA screenStrip2+&05,X
 ADC #1
 STA screenStrip2+&06,X
 ADC #1
 STA screenStrip2+&07,X
 ADC #1
 STA screenStrip2+&08,X
 ADC #1
 STA screenStrip2+&09,X
 ADC #1
 STA screenStrip2+&0A,X
 ADC #1
 STA screenStrip2+&0B,X
 ADC #1
 STA screenStrip2+&0C,X
 ADC #1
 STA screenStrip2+&0D,X
 ADC #1
 STA screenStrip2+&0E,X
 ADC #1
 STA screenStrip2+&0F,X
 ADC #1
 STA screenStrip2+&10,X
 ADC #1
 STA screenStrip2+&11,X
 ADC #1
 STA screenStrip2+&12,X
 ADC #1
 STA screenStrip2+&13,X
 ADC #1
 STA screenStrip2+&14,X
 ADC #1
 STA screenStrip2+&15,X
 ADC #1
 STA screenStrip2+&16,X
 ADC #1
 STA screenStrip2+&17,X
 ADC #1
 STA screenStrip2+&18,X
 ADC #1
 STA screenStrip2+&19,X
 ADC #1
 STA screenStrip2+&1A,X
 ADC #1
 STA screenStrip2+&1B,X
 ADC #1
 STA screenStrip2+&1C,X
 ADC #1
 STA screenStrip2+&1D,X
 ADC #1
 STA screenStrip2+&1E,X
 ADC #1
 STA screenStrip2+&1F,X
 ADC #1
 STA screenStrip2+&20,X
 ADC #1
 STA screenStrip2+&21,X
 ADC #1
 STA screenStrip2+&22,X
 ADC #1
 STA screenStrip2+&23,X
 ADC #1
 STA screenStrip2+&24,X
 ADC #1
 STA screenStrip2+&25,X
 ADC #1
 STA screenStrip2+&26,X
 ADC #1
 STA screenStrip2+&27,X
 TXA
 CLC
 ADC #&28
 TAX
 CPX #&C8
 BCS CB32B
 JMP CB241

.CB32B

 LDX #0
 CLC

.CB32E

 BCC CB346
 LDA screenStrip1+&01,X
 JMP CB346

 LDA screenStrip1+&27,X
 JMP CB346

 LDA screenStrip1+&28,X
 JMP CB346

 TYA

.CB345

 LDY screenStrip1,X

.CB346

 STA screenStrip1,X

.CB349

 ADC #1
 STA screenStrip1+&01,X
 ADC #1
 STA screenStrip1+&02,X
 ADC #1
 STA screenStrip1+&03,X
 ADC #1
 STA screenStrip1+&04,X
 ADC #1
 STA screenStrip1+&05,X
 ADC #1
 STA screenStrip1+&06,X
 ADC #1
 STA screenStrip1+&07,X
 ADC #1
 STA screenStrip1+&08,X
 ADC #1
 STA screenStrip1+&09,X
 ADC #1
 STA screenStrip1+&0A,X
 ADC #1
 STA screenStrip1+&0B,X
 ADC #1
 STA screenStrip1+&0C,X
 ADC #1
 STA screenStrip1+&0D,X
 ADC #1
 STA screenStrip1+&0E,X
 ADC #1
 STA screenStrip1+&0F,X
 ADC #1
 STA screenStrip1+&10,X
 ADC #1
 STA screenStrip1+&11,X
 ADC #1
 STA screenStrip1+&12,X
 ADC #1
 STA screenStrip1+&13,X
 ADC #1
 STA screenStrip1+&14,X
 ADC #1
 STA screenStrip1+&15,X
 ADC #1
 STA screenStrip1+&16,X
 ADC #1
 STA screenStrip1+&17,X
 ADC #1
 STA screenStrip1+&18,X
 ADC #1
 STA screenStrip1+&19,X
 ADC #1
 STA screenStrip1+&1A,X
 ADC #1
 STA screenStrip1+&1B,X
 ADC #1
 STA screenStrip1+&1C,X
 ADC #1
 STA screenStrip1+&1D,X
 ADC #1
 STA screenStrip1+&1E,X
 ADC #1
 STA screenStrip1+&1F,X
 ADC #1
 STA screenStrip1+&20,X
 ADC #1
 STA screenStrip1+&21,X
 ADC #1
 STA screenStrip1+&22,X
 ADC #1
 STA screenStrip1+&23,X
 ADC #1
 STA screenStrip1+&24,X
 ADC #1
 STA screenStrip1+&25,X
 ADC #1
 STA screenStrip1+&26,X
 ADC #1
 STA screenStrip1+&27,X
 TXA
 CLC
 ADC #&28
 TAX
 CPX #&C8
 BCS CB418
 JMP CB32E

.CB418

 LDX #0
 CLC

.CB41B

 BCC CB433
 LDA screenStrip0+&01,X
 JMP CB433

 LDA screenStrip0+&27,X
 JMP CB433

 LDA screenStrip0+&28,X
 JMP CB433

 TYA

.CB432

 LDY screenStrip0,X

.CB433

 STA screenStrip0,X

.CB436

 ADC #1
 STA screenStrip0+&01,X
 ADC #1
 STA screenStrip0+&02,X
 ADC #1
 STA screenStrip0+&03,X
 ADC #1
 STA screenStrip0+&04,X
 ADC #1
 STA screenStrip0+&05,X
 ADC #1
 STA screenStrip0+&06,X
 ADC #1
 STA screenStrip0+&07,X
 ADC #1
 STA screenStrip0+&08,X
 ADC #1
 STA screenStrip0+&09,X
 ADC #1
 STA screenStrip0+&0A,X
 ADC #1
 STA screenStrip0+&0B,X
 ADC #1
 STA screenStrip0+&0C,X
 ADC #1
 STA screenStrip0+&0D,X
 ADC #1
 STA screenStrip0+&0E,X
 ADC #1
 STA screenStrip0+&0F,X
 ADC #1
 STA screenStrip0+&10,X
 ADC #1
 STA screenStrip0+&11,X
 ADC #1
 STA screenStrip0+&12,X
 ADC #1
 STA screenStrip0+&13,X
 ADC #1
 STA screenStrip0+&14,X
 ADC #1
 STA screenStrip0+&15,X
 ADC #1
 STA screenStrip0+&16,X
 ADC #1
 STA screenStrip0+&17,X
 ADC #1
 STA screenStrip0+&18,X
 ADC #1
 STA screenStrip0+&19,X
 ADC #1
 STA screenStrip0+&1A,X
 ADC #1
 STA screenStrip0+&1B,X
 ADC #1
 STA screenStrip0+&1C,X
 ADC #1
 STA screenStrip0+&1D,X
 ADC #1
 STA screenStrip0+&1E,X
 ADC #1
 STA screenStrip0+&1F,X
 ADC #1
 STA screenStrip0+&20,X
 ADC #1
 STA screenStrip0+&21,X
 ADC #1
 STA screenStrip0+&22,X
 ADC #1
 STA screenStrip0+&23,X
 ADC #1
 STA screenStrip0+&24,X
 ADC #1
 STA screenStrip0+&25,X
 ADC #1
 STA screenStrip0+&26,X
 ADC #1
 STA screenStrip0+&27,X
 TXA
 CLC
 ADC #&28
 TAX
 CPX #&C8
 BCS CB505
 JMP CB41B

.CB505

 LDA #1
 LDX LB004
 CPX #&C8
 BCS CB530
 STA CB072+2,X
 STA CB15D+2,X
 STA CB258+2,X
 STA CB345+2,X
 STA CB432+2,X
 CPX #&C3
 BCS CB530
 STA CB076+1,X
 STA CB163+1,X
 STA CB25C+1,X
 STA CB349+1,X
 STA CB436+1,X

.CB530

 LDX yScreenOffset
 LDA L3A60,X
 CLC
 ADC xScreenOffset
 STA L7FE8
 RTS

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
