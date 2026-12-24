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

 SPRITES = &7000        \ The address of the four sprite definitions (sprite 0
                        \ contains the sights, sprites 1 to 3 are the scanner
                        \ contents)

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
INCLUDE "library/c64/main/variable/skipkeyboardcheck.asm"
INCLUDE "library/common/main/subroutine/updateenemytimers.asm"
INCLUDE "library/c64/main/variable/timeradjust.asm"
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
INCLUDE "library/c64/main/variable/scannersprite.asm"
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
INCLUDE "library/c64/main/variable/soundeffectstore.asm"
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
INCLUDE "library/c64/main/variable/overflowbuffer.asm"
INCLUDE "library/c64/main/variable/objyawanglestore.asm"
INCLUDE "library/c64/main/variable/objyawwidthstore.asm"
INCLUDE "library/c64/main/variable/objyawoffsetstore.asm"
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
\       Name: rowToCharAddrLo
\       Type: Variable
\   Category: Graphics
\    Summary: A table to convert a screen buffer character row number into the
\             address of that row within the character sets (low byte)
\
\ ******************************************************************************

.rowToCharAddrLo

 EQUB LO(characterSet4 + 40*8 * 1)
 EQUB LO(characterSet4 + 40*8 * 2)
 EQUB LO(characterSet4 + 40*8 * 3)
 EQUB LO(characterSet4 + 40*8 * 4)
 EQUB LO(characterSet4 + 40*8 * 5)
 EQUB LO(characterSet3)
 EQUB LO(characterSet3 + 40*8 * 1)
 EQUB LO(characterSet3 + 40*8 * 2)
 EQUB LO(characterSet3 + 40*8 * 3)
 EQUB LO(characterSet3 + 40*8 * 4)
 EQUB LO(characterSet2 + 40*8 * 5)
 EQUB LO(characterSet2)
 EQUB LO(characterSet2 + 40*8 * 1)
 EQUB LO(characterSet2 + 40*8 * 2)
 EQUB LO(characterSet2 + 40*8 * 3)
 EQUB LO(characterSet1 + 40*8 * 4)
 EQUB LO(characterSet1 + 40*8 * 5)
 EQUB LO(characterSet1)
 EQUB LO(characterSet1 + 40*8 * 1)
 EQUB LO(characterSet1 + 40*8 * 2)
 EQUB LO(characterSet0 + 40*8 * 3)
 EQUB LO(characterSet0 + 40*8 * 4)
 EQUB LO(characterSet0 + 40*8 * 5)
 EQUB LO(characterSet0 + 40*8 * 1)
 EQUB LO(characterSet4)

 EQUB &FF, &FF          \ These bytes appear to be unused
 EQUB &FF, &FF          \
 EQUB &FF, &FF          \ These values are workspace noise and have no meaning
 EQUB &FF

\ ******************************************************************************
\
\       Name: rowToCharAddrHi
\       Type: Variable
\   Category: Graphics
\    Summary: A table to convert a screen buffer character row number into the
\             address of that row within the character sets (low byte)
\
\ ******************************************************************************

.rowToCharAddrHi

 EQUB HI(characterSet4 + 40*8 * 1)
 EQUB HI(characterSet4 + 40*8 * 2)
 EQUB HI(characterSet4 + 40*8 * 3)
 EQUB HI(characterSet4 + 40*8 * 4)
 EQUB HI(characterSet4 + 40*8 * 5)
 EQUB HI(characterSet3)
 EQUB HI(characterSet3 + 40*8 * 1)
 EQUB HI(characterSet3 + 40*8 * 2)
 EQUB HI(characterSet3 + 40*8 * 3)
 EQUB HI(characterSet3 + 40*8 * 4)
 EQUB HI(characterSet2 + 40*8 * 5)
 EQUB HI(characterSet2)
 EQUB HI(characterSet2 + 40*8 * 1)
 EQUB HI(characterSet2 + 40*8 * 2)
 EQUB HI(characterSet2 + 40*8 * 3)
 EQUB HI(characterSet1 + 40*8 * 4)
 EQUB HI(characterSet1 + 40*8 * 5)
 EQUB HI(characterSet1)
 EQUB HI(characterSet1 + 40*8 * 1)
 EQUB HI(characterSet1 + 40*8 * 2)
 EQUB HI(characterSet0 + 40*8 * 3)
 EQUB HI(characterSet0 + 40*8 * 4)
 EQUB HI(characterSet0 + 40*8 * 5)
 EQUB HI(characterSet0 + 40*8 * 1)
 EQUB HI(characterSet4)

 EQUB &00, &00          \ These bytes appear to be unused
 EQUB &00, &00
 EQUB &00, &00
 EQUB &00

\ ******************************************************************************
\
\       Name: rowsToDuplicate
\       Type: Variable
\   Category: Graphics
\    Summary: A table that identifies which rows within the character sets need
\             duplicating to enable a smooth switch between sets
\
\ ------------------------------------------------------------------------------
\
\ When switching between character sets, we ensure that the switch between sets
\ won't change the contents of the character row where the raster line interrupt
\ fires. We do this by ensuring that the characters in the first character set
\ match those in the second character set for the row where the switching
\ occurs.
\
\ This table maps rows within character memory to a value. A value of zero means
\ that we do not need to duplicate the characters on this row within the
\ character set, while a non-zero means we do need to duplicate the content,
\ with the value giving the offset of the duplicate character from the original.
\
\ The offset is given as a high byte with a low byte of 0, so a value of &08 in
\ the table means the second character is stored at an offset of &0800 from the
\ first.
\
\ ******************************************************************************

.rowsToDuplicate

 EQUB 0                 \ Duplicate the last row of the first character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the second character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the third character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the fourth character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the fifth character set on
 EQUB 0                 \ the screen, with an offset of &2000
 EQUB 0
 EQUB 0
 EQUB &20

 EQUB &FF, &FF          \ These bytes appear to be unused
 EQUB &FF, &FF          \
 EQUB &FF, &FF          \ These values are workspace noise and have no meaning
 EQUB &FF

\ ******************************************************************************
\
\       Name: startCharacter
\       Type: Variable
\   Category: Graphics
\    Summary: The character number at the start of each character row in the
\             character memory for the unscrolled game screen
\
\ ******************************************************************************

.startCharacter

 EQUB 0, 40, 80, 120, 160, 200  \ Rows 0 to 5
 EQUB 0, 40, 80, 120, 160, 200  \ Rows 6 to 11
 EQUB 0, 40, 80, 120, 160, 200  \ Rows 12 to 17
 EQUB 0, 40, 80, 120, 160, 200  \ Rows 18 to 23
 EQUB 40                        \ Row 24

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
INCLUDE "library/c64/main/variable/chequeredflag.asm"
INCLUDE "library/c64/main/variable/chequeredflagend.asm"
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
\    Summary: Implement the BBC Micro operating system's OSWRCH call to write a
\             character
\
\ ******************************************************************************

.HandleOSWRCH

 STA characterOSWRCH    \ Set characterOSWRCH to the character we want to write

 STX xStoreOS           \ Store X in xStoreOS so it can be preserved across
                        \ calls to OSWRCH

 STY yStoreOS           \ Store Y in yStoreOS so it can be preserved across
                        \ calls to OSWRCH

 LDA L8A69              \ ???
 BNE wrch1
 LDA characterOSWRCH
 JMP wrch11

.wrch1

 INC L8A6A
 CMP #&19
 BNE wrch3
 LDA L8A6A
 CMP #5
 BNE wrch2
 LDA characterOSWRCH
 STA L8CB5
 JMP wrch9

.wrch2

 JMP wrch29

.wrch3

 CMP #&1F
 BNE wrch5
 LDA L8A6A
 CMP #2
 BEQ wrch4
 LDA characterOSWRCH
 ASL A
 STA xTextCursor
 JMP wrch10

.wrch4

 LDA characterOSWRCH
 STA yTextCursor
 JMP wrch9

.wrch5

 CMP #&12
 BNE wrch8
 LDA L8A6A
 CMP #1
 BEQ wrch10
 LDX characterOSWRCH
 BPL wrch6
 TXA
 AND #&7F
 TAX
 LDA L8A65,X
 STA L8CB4
 LDX L8CAF
 CPX #5
 BNE wrch7
 STA L8CE4
 JMP wrch9

.wrch6

 LDA L8A65,X
 STA L8CB3
 LDX L8CAF
 CPX #5
 BNE wrch7
 STA L8CE3

.wrch7

 JMP wrch9

.wrch8

 CMP #&11
 BNE wrch9
 LDA characterOSWRCH
 AND #&7F
 TAX
 LDA L8A65,X
 STA L8CB2
 LDX L8CAF
 CPX #4
 BNE wrch9
 STA L8CE4

.wrch9

 LDA #0
 STA L8A69

.wrch10

 JMP wrch29

.wrch11

 CMP #&1F
 BEQ wrch12
 CMP #&12
 BEQ wrch12
 CMP #&19
 BEQ wrch12
 CMP #&11
 BNE wrch13

.wrch12

 STA L8A69
 LDA #0
 STA L8A6A
 JMP wrch29

.wrch13

 CMP #9
 BNE wrch15
 LDA xTextCursor
 CLC
 ADC #2
 CMP #40
 BCC wrch14
 LDA #0

.wrch14

 STA xTextCursor
 JMP wrch29

.wrch15

 CMP #8
 BNE wrch18
 DEC xTextCursor
 DEC xTextCursor
 BPL wrch17
 DEC yTextCursor
 BPL wrch16
 LDA #24
 STA yTextCursor

.wrch16

 LDA #38
 STA xTextCursor

.wrch17

 JMP wrch29

.wrch18

 CMP #&0A
 BNE wrch19
 JSR PrintLineFeed
 JMP wrch29

.wrch19

 CMP #&0D
 BNE wrch20
 LDA #0
 STA xTextCursor
 JMP wrch29

.wrch20

 CMP #&20
 BCS wrch23
 CMP #4
 BNE wrch21
 STA L8CAF
 LDA #0
 STA L8CB0
 LDA L8CB2
 STA L8CE4
 LDA L8CB1
 STA L8CE3
 JMP wrch29

.wrch21

 CMP #5
 BNE wrch22
 STA L8CAF
 LDA #&FF
 STA L8CB0
 LDA L8CB4
 STA L8CE4
 LDA L8CB3
 STA L8CE3

.wrch22

 JMP wrch29

.wrch23

 CMP #&7F
 BNE wrch24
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
 JMP wrch29

.wrch24

 CMP #&80
 BCC wrch25
 JMP wrch29

.wrch25

 STA characterFont
 LDA #0
 ASL characterFont
 ROL A
 ASL characterFont
 ROL A
 ASL characterFont
 ROL A
 CLC
 ADC #&80
 STA &00F1
 LDA yTextCursor
 ASL A
 ASL A
 CLC
 ADC yTextCursor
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
 ADC xTextCursor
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
 BPL wrch26
 INC L00F4
 DEY

.wrch26

 LDA (characterFont),Y
 LSR A
 LSR A
 LSR A
 LSR A
 TAX
 JSR PrintCharacterHalf
 DEY
 BPL wrch26
 LDA L00F4
 CLC
 ADC #8
 STA L00F4
 LDA L00F4+1
 ADC #0
 STA L00F4+1
 LDY #7
 BIT L8CB5
 BPL wrch27
 DEY

.wrch27

 LDA (characterFont),Y
 AND #&0F
 TAX
 JSR PrintCharacterHalf
 DEY
 BPL wrch27
 LDA xTextCursor
 CLC
 ADC #2
 CMP #&28
 BCC wrch28
 JSR PrintLineFeed
 LDA #0

.wrch28

 STA xTextCursor

.wrch29

 LDA characterOSWRCH    \ Restore the value of A from characterOSWRCH that we
                        \ stored at the start of the routine, so that it's
                        \ preserved

 LDX xStoreOS           \ Restore the value of X from xStoreOS that we
                        \ stored at the start of the routine, so that it's
                        \ preserved

 LDY yStoreOS           \ Restore the value of Y from yStoreOS that we
                        \ stored at the start of the routine, so that it's
                        \ preserved

 RTS                    \ Return from the subroutine

INCLUDE "library/c64/main/subroutine/printlinefeed.asm"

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

INCLUDE "library/c64/main/variable/xtextcursor.asm"
INCLUDE "library/c64/main/variable/ytextcursor.asm"

\ ******************************************************************************
\
\       Name: L8CE7
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.L8CE7

 SKIP 0

\ ******************************************************************************
\
\       Name: keyToScan
\       Type: Variable
\   Category: Text
\    Summary: The key we are currently scanning for in the OSRDCH routine
\
\ ******************************************************************************

.keyToScan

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
\       Name: characterOSWRCH
\       Type: Variable
\   Category: Text
\    Summary: The character we are writing in the HandleOSWRCH routine
\
\ ******************************************************************************

.characterOSWRCH

 EQUB 0

\ ******************************************************************************
\
\       Name: xStoreOS
\       Type: Variable
\   Category: Text
\    Summary: Temporary storage for X so it can be preserved through calls to
\             OSWRCH and OSRDCH
\
\ ******************************************************************************

.xStoreOS

 EQUB 0

\ ******************************************************************************
\
\       Name: yStoreOS
\       Type: Variable
\   Category: Text
\    Summary: Temporary storage for Y so it can be preserved through calls to
\             OSWRCH and OSRDCH
\
\ ******************************************************************************

.yStoreOS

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
\       Name: lowerCaseMask
\       Type: Variable
\   Category: Text
\    Summary: ???
\
\ ******************************************************************************

.lowerCaseMask

 EQUB 0

\ ******************************************************************************
\
\       Name: previousKeyPress
\       Type: Variable
\   Category: Text
\    Summary: The key number of the key that was pressed and returned by the
\             previous call to OSRDCH
\
\ ******************************************************************************

.previousKeyPress

 EQUB 0

INCLUDE "library/c64/main/variable/bbccolourtoc64.asm"
INCLUDE "library/c64/main/subroutine/scanforspecifickey.asm"
INCLUDE "library/c64/main/variable/keyboardmask.asm"
INCLUDE "library/c64/main/subroutine/handleosrdch.asm"
INCLUDE "library/c64/main/subroutine/handleosword.asm"
INCLUDE "library/c64/main/subroutine/handleosword10.asm"

\ ******************************************************************************
\
\       Name: HandleOSWORD7
\       Type: Subroutine
\   Category: Sound
\    Summary: Implement OSWORD 7, which makes a sound
\
\ ------------------------------------------------------------------------------
\
\ Arguments
\
\   (Y X)               The address of the OSWORD parameter block
\
\ ******************************************************************************

.HandleOSWORD7

 STX osword7Block       \ Set osword7Block(1 0) to the address of the parameter
 STY osword7Block+1     \ block in (Y X)

 LDY #0                 \ Set X to the first byte in the parameter block, which
 LDA (osword7Block),Y   \ contains the voice number ???
 TAX

 STA L8E83              \ ???

 LDA #&80
 STA L8E96,X
 STA L8E86,X
 LDA voiceOffset,X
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
 BPL make2
 PHA
 LDA L8E82
 LSR A
 LSR A
 LSR A
 LSR A
 AND #7
 TAY
 PLA

.make1

 LSR A
 ROR L8E80
 DEY
 BPL make1

.make2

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
 BMI make4
 LDA #0
 STA L8E9A,X
 STA L8E9E,X
 LDA #7
 STA L8E84
 LDA L8EBE,X
 TAX

.make3

 LDA LAC40,Y
 STA L8EA6,X
 INX
 INY
 DEC L8E84
 BNE make3
 LDX L8E83
 LDA L8EBE,X
 STA L8E96,X

.make4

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
\       Name: voiceOffset
\       Type: Variable
\   Category: Sound
\    Summary: The offset from SID+&00 of each voice's SID registers
\
\ ******************************************************************************

.voiceOffset

 EQUB 0                 \ Offset from SID+&00 of voice 1's SID registers

 EQUB 7                 \ Offset from SID+&00 of voice 2's SID registers

 EQUB 14                \ Offset from SID+&00 of voice 3's SID registers

\ ******************************************************************************
\
\       Name: L8EBE
\       Type: Variable
\   Category: Sound
\    Summary: ???
\
\ ******************************************************************************

.L8EBE

 EQUB 0

 EQUB 7

 EQUB 14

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

.sidj1

 LDA L8E86,X
 BEQ sidj2
 BMI sidj3
 DEC L8E86,X
 BNE sidj3
 LDY voiceOffset,X
 LDA L8EA2,X
 STA SID+&04,Y
 LDA L8E8E,X
 STA L8E92,X

.sidj2

 LDA L8E92,X
 BEQ sidj3
 DEC L8E92,X
 BNE sidj3
 LDA #&80
 STA L8E96,X
 LDY voiceOffset,X
 LDA #0
 STA SID+&06,Y
 STA SID+&04,Y

.sidj3

 DEX
 BPL sidj1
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

.sidi1

 LDY L8E96,X
 BMI sidi6
 LDA L8EA6,Y
 AND L8E85
 BEQ sidi6
 DEC L8E9A,X
 BMI sidi3
 BNE sidi5

.sidi2

 LDA L8E9E,X
 CLC
 ADC #1
 CMP #3
 BCC sidi4
 LDY L8E96,X
 LDA L8EA6,Y
 BMI sidi7

.sidi3

 LDA #0

.sidi4

 STA L8E9E,X
 CLC
 ADC L8E96,X
 TAY
 LDA L8EAA,Y
 STA L8E9A,X
 BEQ sidi2

.sidi5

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
 LDY voiceOffset,X
 STA SID+&01,Y          \ Set SID register &01 (high byte of the frequency)
 PLA

 STA SID+&00,Y          \ Set SID register &00 (low byte of the frequency)

.sidi6

 DEX
 BPL sidi1
 RTS

.sidi7

 LDA #&80
 STA L8E96,X
 BNE sidi6

INCLUDE "library/c64/main/subroutine/handleosbyte.asm"
INCLUDE "library/c64/main/subroutine/handleosbyte21.asm"
INCLUDE "library/c64/main/subroutine/handleosbyte129.asm"
INCLUDE "library/c64/main/subroutine/ignorenmis.asm"
INCLUDE "library/c64/main/subroutine/ignoreirqs.asm"

\ ******************************************************************************
\
\       Name: keyNumberToASCII
\       Type: Variable
\   Category: Keyboard
\    Summary: A table for converting keyboard matrix numbers into upper case or
\             lower case ASCII characters
\
\ ******************************************************************************

.keyNumberToASCII

 EQUB &7F, "3579+\1"        \ Row 0 (&7F is INSERT/DELETE)
 EQUB &0D, "WRYIP*", 0      \ Row 1 (&0D is RETURN, 0 is left arrow)
 EQUB 0, "ADGJL;", 0        \ Row 2 (0 is cursor left/right, 0 is CTRL)
 EQUB 0, "4680-", &1E, "2"  \ Row 3 (0 is F7, &1E is CLR/HOME)
 EQUB 0, "ZCBM.", &10, " "  \ Row 4 (0 is F1, &10 is right SHIFT)
 EQUB 0, "SFHK:=", 0        \ Row 5 (0 is F3, 0 is C=)
 EQUB 0, "ETUO@^Q"          \ Row 6 (0 is F5)
 EQUB 0, &10, "XVN,/", 0    \ Row 7 (0 is cursor up/down, &10 is right SHIFT,
                            \        0 is RUN/STOP)

 EQUB &7F, "3579+\1"        \ Row 0 (&7F is INSERT/DELETE)
 EQUB &0D, "wryip*", 0      \ Row 1 (&0D is RETURN, 0 is left arrow)
 EQUB 0, "adgjl;", 0        \ Row 2 (0 is cursor left/right, 0 is CTRL)
 EQUB 0, "4680-", &1E, "2"  \ Row 3 (0 is F7, &1E is CLR/HOME)
 EQUB 0, "zcbm.", 0, " "    \ Row 4 (0 is F1, 0 is right SHIFT)
 EQUB 0, "sfhk:=", 0        \ Row 5 (0 is F3, 0 is C=)
 EQUB 0, "etuo@^q"          \ Row 6 (0 is F5)
 EQUB 0, 0, "xvn,?", 0      \ Row 7 (0 is cursor up/down, 0 is right SHIFT,
                            \        0 is RUN/STOP)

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

.bdot1

 JSR GetRandomNumber    \ ???
 AND #&0F
 CLC
 ADC L94CF
 CMP #&18
 BCC bdot2
 SBC #&18

.bdot2

 STA L94CF
 CLC
 ADC yScreenOffset
 CMP #&19
 BCC bdot3
 SBC #&19

.bdot3

 TAX
 LDA randomGenerator+1
 AND #&3F
 CLC
 ADC L94D0
 BCS bdot4
 CMP #&50
 BCC bdot5

.bdot4

 SBC #&50

.bdot5

 STA L94D0
 CLC
 ADC rowToCharAddrLo,X
 STA screenAddr
 STA L00A1
 LDA rowToCharAddrHi,X
 ADC #0
 STA screenAddr+1
 CLC
 ADC rowsToDuplicate,X
 STA L00A1+1
 LDA randomGenerator+2
 ASL A
 ROL A
 ROL A
 AND #3
 TAX
 LDY #&F0

.bdot6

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
 BNE bdot6
 DEC dotCounter
 BNE bdot1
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
INCLUDE "library/c64/main/variable/characterset.asm"
INCLUDE "library/c64/main/variable/rasterlines.asm"
INCLUDE "library/c64/main/variable/viccharacterset.asm"
INCLUDE "library/c64/main/variable/dogameinterrupts.asm"
INCLUDE "library/c64/main/variable/firstcharacterset.asm"

 EQUB &00               \ This byte appears to be unused

INCLUDE "library/c64/main/subroutine/setuprasterlines.asm"
INCLUDE "library/common/main/subroutine/irqhandler.asm"

\ ******************************************************************************
\
\       Name: sightsDeltaLo
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel values to add to the coordinates of the sights sprite when
\             panning the screen (low bytes)
\
\ ******************************************************************************

.sightsDeltaLo

 EQUB LO(-8)            \ Direction 0 = -8 (pan right, scroll left)
 EQUB LO(8)             \ Direction 1 =  8 (pan left, scroll right)
 EQUB LO(8)             \ Direction 2 =  8 (pan up, scroll down)
 EQUB LO(-8)            \ Direction 3 = -8 (pan down, scroll up)

\ ******************************************************************************
\
\       Name: sightsDeltaHi
\       Type: Variable
\   Category: Graphics
\    Summary: Pixel values to add to the coordinates of the sights sprite when
\             panning the screen (high bytes)
\
\ ******************************************************************************

.sightsDeltaHi

 EQUB HI(-8)            \ Direction 0 = -8 (pan right, scroll left)
 EQUB HI(8)             \ Direction 1 =  8 (pan left, scroll right)

\ ******************************************************************************
\
\       Name: UpdateScreenOffset
\       Type: Subroutine
\   Category: Graphics
\    Summary: Update the screen and character offsets to implement a screen pan,
\             and move the sights along with the pan if required
\
\ ------------------------------------------------------------------------------
\
\ This routine performs the following sequential calculations on a pan:
\
\   * Pan right (so screen moves left):
\
\       xScreenOffset = (xScreenOffset + 1) mod 40
\       yScreenOffset = yScreenOffset
\
\       xCharacterOffset = (xScreenOffset + 39) mod 40
\       yCharacterOffset = yScreenOffset
\
\   * Pan left (so screen moves right):
\
\       xScreenOffset = (xScreenOffset - 1) mod 40
\       yScreenOffset = yScreenOffset
\
\       xCharacterOffset = xScreenOffset
\       yCharacterOffset = yScreenOffset
\
\   * Pan up (so screen moves down):
\
\       xScreenOffset = xScreenOffset
\       yScreenOffset = (yScreenOffset - 1) mod 25
\
\       xCharacterOffset = xScreenOffset
\       yCharacterOffset = yScreenOffset
\
\   * Pan down (so screen moves up):
\
\       xScreenOffset = xScreenOffset
\       yScreenOffset = (yScreenOffset + 1) mod 25
\
\       xCharacterOffset = xScreenOffset
\       yCharacterOffset = (yScreenOffset + 23) mod 25
\
\ The calculations are sequential, so here they are expressed in terms of before
\ and after values:
\
\   * Pan right (so screen moves left):
\
\       xScreenOffset' = (xScreenOffset + 1) mod 40
\       yScreenOffset' = yScreenOffset
\
\       xCharacterOffset' = (xScreenOffset + 40) mod 40
\       yCharacterOffset' = yScreenOffset
\
\   * Pan left (so screen moves right):
\
\       xScreenOffset' = (xScreenOffset - 1) mod 40
\       yScreenOffset' = yScreenOffset
\
\       xCharacterOffset' = (xScreenOffset - 1) mod 40
\       yCharacterOffset' = yScreenOffset
\
\   * Pan up (so screen moves down):
\
\       xScreenOffset' = xScreenOffset
\       yScreenOffset' = (yScreenOffset - 1) mod 25
\
\       xCharacterOffset' = xScreenOffset
\       yCharacterOffset' = (yScreenOffset - 1) mod 25
\
\   * Pan down (so screen moves up):
\
\       xScreenOffset' = xScreenOffset
\       yScreenOffset' = (yScreenOffset + 1) mod 25
\
\       xCharacterOffset' = xScreenOffset
\       yCharacterOffset' = (yScreenOffset + 24) mod 25
\
\ ******************************************************************************

.UpdateScreenOffset

 LDY lastPanKeyPressed  \ Set Y to the direction of the last pan key that was
                        \ pressed (which may not still be held down)
                        \
                        \ So this contains the direction of any scrolling that
                        \ we still need to apply, as follows:
                        \
                        \   * 0 = pan right
                        \
                        \   * 1 = pan left
                        \
                        \   * 2 = pan up
                        \
                        \   * 3 = pan down
                        \
                        \ We use this as an index into various tables, to look
                        \ up the correct values for the direction in which we
                        \ want to scroll

 CPY #2                 \ If the panning direction in Y is up or down, jump to
 BCS soff5              \ soff5 to pan vertically

                        \ If we get here then Y is 0 or 1 and the panning
                        \ direction is right or left

 LDA xScreenOffset      \ Set A to xScreenOffset plus the Y-th entry from the
 CLC                    \ screenDelta table, which calculates the following:
 ADC screenDelta,Y      \
                        \   * Pan right (so screen moves left):
                        \     A = xScreenOffset + 1
                        \
                        \   * Pan left (so screen moves right):
                        \     A = xScreenOffset - 1

 BPL soff1              \ If the result is positive then skip the following two
                        \ instructions

 LDA #39                \ We just decremented A below zero, so set A = 39 to
                        \ keep A in the range 0 to 39 like this:
                        \
                        \   A = (xScreenOffset - 1) mod 40

 BNE soff2              \ Jump to soff2 to set this as the value of
                        \ xScreenOffset (this BNE is effectively a JMP as A is
                        \ never zero)

.soff1

 CMP #40                \ If A < 40 then A is in the range 0 to 39, so jump to
 BCC soff2              \ soff2 to set this as the value of xScreenOffset

 LDA #0                 \ We just incremented A past 39, so set A = 0 to use as
                        \ the new value of xScreenOffset, so A is kept in the
                        \ range 0 to 39 and we have this:
                        \
                        \   A = (xScreenOffset + 1) mod 40

.soff2

 STA xScreenOffset      \ Store the value of A in xScreenOffset, so we have the
                        \ following:
                        \
                        \   * Pan right (so screen moves left):
                        \     xScreenOffset = (xScreenOffset + 1) mod 40
                        \
                        \   * Pan left (so screen moves right):
                        \     xScreenOffset = (xScreenOffset - 1) mod 40

 CLC                    \ Set A to the new value of xScreenOffset plus the Y-th
 ADC characterDelta,Y   \ entry from the characterDelta table, which calculates
                        \ the following:
                        \
                        \   * Pan right (so screen moves left):
                        \     A = xScreenOffset + 39
                        \
                        \   * Pan left (so screen moves right):
                        \     A = xScreenOffset + 0

 CMP #40                \ If A < 40 then A is in the range 0 to 39, so jump to
 BCC soff3              \ soff3 to set this as the value of xCharacterOffset

 SBC #40                \ We just incremented A past 39, so set A = A - 40 to
                        \ keep A in the range 0 to 39 like this:
                        \
                        \   A = (xScreenOffset + 39) mod 40
                        \
                        \ The subtraction works because we passed through a BCC,
                        \ so we know the C flag is set

.soff3

 STA xCharacterOffset   \ Store the value of A in xCharacterOffset, so we have the
                        \ following:
                        \
                        \   * Pan right (so screen moves left):
                        \     xCharacterOffset = (xScreenOffset + 39) mod 40
                        \
                        \   * Pan left (so screen moves right):
                        \     xCharacterOffset = xScreenOffset

 LDA yScreenOffset      \ Set yCharacterOffset = yScreenOffset
 STA yCharacterOffset   \
                        \ So we have now updated both xCharacterOffset and
                        \ yCharacterOffset to the required values

 BIT sightsAreVisible   \ If bit 7 of sightsAreVisible is clear then the sights
 BPL soff4              \ are not being shown, so jump to soff4 to skip the
                        \ following

                        \ The sights are being shown so we must be scrolling the
                        \ screen because the sights are moving off the side of
                        \ the screen, so we move the sights along with the
                        \ scroll by updating the x-coordinate of sprite 0, which
                        \ contains the sights

 SEI                    \ Disable interrupts while we configure the VIC-II

 LDA VIC+&00            \ Update the nine-bit x-coordinate of sprite 0 (the
 CLC                    \ sights) in VIC registers &00 and &10 as follows:
 ADC sightsDeltaLo,Y    \
 STA VIC+&00            \   * Pan right (so screen moves left):
                        \     x = x + 8
                        \
                        \   * Pan left (so screen moves right):
                        \     x = x - 8
                        \
                        \ Starting with the low bytes

 LDA VIC+&10            \ And then the high bytes
 ADC sightsDeltaHi,Y
 STA VIC+&10

 CLI                    \ Enable interrupts again

 LDA xSights            \ Set xSightsSprite = xSights to undo any movement
 STA xSightsSprite      \ applied in the MoveSightsSideways routine that
                        \ triggered the scroll

.soff4

 JMP soff9              \ Jump to soff9 to decrement the scroll counter and
                        \ return from the sburoutine

.soff5

                        \ If we get here then Y is 2 or 3 and the panning
                        \ direction is up or down

 LDA yScreenOffset      \ Set A to yScreenOffset plus the Y-th entry from the
 CLC                    \ screenDelta table, which calculates the following:
 ADC screenDelta,Y      \
                        \   * Pan up (so screen moves down):
                        \     A = yScreenOffset - 1
                        \
                        \   * Pan down (so screen moves up):
                        \     A = yScreenOffset + 1

 BPL soff6              \ If the result is positive then skip the following two
                        \ instructions

 LDA #24                \ We just decremented A below zero, so set A = 24 to
                        \ keep A in the range 0 to 24 like this:
                        \
                        \   A = (yScreenOffset - 1) mod 25

 BNE soff7              \ Jump to soff7 to set this as the value of
                        \ yScreenOffset (this BNE is effectively a JMP as A is
                        \ never zero)

.soff6

 CMP #25                \ If A < 25 then A is in the range 0 to 24, so jump to
 BCC soff7              \ soff7 to set this as the value of yScreenOffset

 LDA #0                 \ We just incremented A past 24, so set A = 0 to use as
                        \ the new value of yScreenOffset, so A is kept in the
                        \ range 0 to 24 and we have this:
                        \
                        \   A = (yScreenOffset + 1) mod 25

.soff7

 STA yScreenOffset      \ Store the value of A in yScreenOffset, so we have the
                        \ following:
                        \
                        \   * Pan up (so screen moves down):
                        \     yScreenOffset = (yScreenOffset - 1) mod 25
                        \
                        \   * Pan down (so screen moves up):
                        \     yScreenOffset = (yScreenOffset + 1) mod 25

 CLC                    \ Set A to the new value of yScreenOffset plus the Y-th
 ADC characterDelta,Y   \ entry from the characterDelta table, which calculates
                        \ the following:
                        \
                        \   * Pan up (so screen moves down):
                        \     A = yScreenOffset + 0
                        \
                        \   * Pan down (so screen moves up):
                        \     A = yScreenOffset + 23

 CMP #25                \ If A < 25 then A is in the range 0 to 24, so jump to
 BCC soff8              \ soff8 to set this as the value of yCharacterOffset

 SBC #25                \ We just incremented A past 24, so set A = A - 25 to
                        \ keep A in the range 0 to 24 like this:
                        \
                        \   A = (xScreenOffset + 23) mod 25
                        \
                        \ The subtraction works because we passed through a BCC,
                        \ so we know the C flag is set

.soff8

 STA yCharacterOffset   \ Store the value of A in yCharacterOffset, so we have the
                        \ following:
                        \
                        \   * Pan up (so screen moves down):
                        \     yCharacterOffset = yScreenOffset
                        \
                        \   * Pan down (so screen moves up):
                        \     yCharacterOffset = (yScreenOffset + 23) mod 25

 LDA xScreenOffset      \ Set xCharacterOffset = xScreenOffset
 STA xCharacterOffset   \
                        \ So we have now updated both xCharacterOffset and
                        \ yCharacterOffset to the required values

 BIT sightsAreVisible   \ If bit 7 of sightsAreVisible is clear then the sights
 BPL soff9              \ are not being shown, so jump to soff9 to skip the
                        \ following

                        \ The sights are being shown so we must be scrolling the
                        \ screen because the sights are moving off the side of
                        \ the screen, so we move the sights along with the
                        \ scroll by updating the y-coordinate of sprite 0, which
                        \ contains the sights

 LDA VIC+&01            \ Update the y-coordinate of sprite 0 (the sights) in
 CLC                    \ VIC register &01 as follows:
 ADC sightsDeltaLo,Y    \
 STA VIC+&01            \   y = y + 8 (for pan up, scroll down, so this moves
                        \              the sights down by one character row)
                        \
                        \   y = y - 8 (for pan down, scroll up, so this moves
                        \              the sights up by one character row)

 LDA ySights            \ Set ySightsSprite = ySights to undo any movement
 STA ySightsSprite      \ applied in the MoveSightsUpDown routine that triggered
                        \ the scroll

.soff9

 DEC scrollCounter      \ Decrement the scroll counter, as we have just scrolled
                        \ the screen by one more step

 RTS                    \ Return from the subroutine

INCLUDE "library/common/main/subroutine/showscreenbuffer.asm"

\ ******************************************************************************
\
\       Name: ShowBufferColumn
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Update the player's scrolling landscape view by copying a 4-pixel
\             wide column from the screen buffer into the character set
\
\ ------------------------------------------------------------------------------
\
\ Copies a column of screen buffer bitmap data, with the top of the column in
\ the screen buffer going into offset (xCharacterOffset, yCharacterOffset) of
\ the character set.
\
\ The column wraps around at the bottom of character memory so the top of the
\ column is from:
\
\  (xCharacterOffset, yCharacterOffset) to (xCharacterOffset, 24)
\
\ and it then wraps around to go from:
\
\  (xCharacterOffset, 0) to (xCharacterOffset, yCharacterOffset - 1) ???
\
\ ******************************************************************************

.ShowBufferColumn

 LDA xCharacterOffset   \ Set xByteOffset(1 0) = xCharacterOffset * 8
 ASL A                  \
 ASL A                  \ This converts the offset in yCharacterOffset from
 ASL A                  \ character blocks into bytes (as each character block
 STA xByteOffset        \ contains eight bytes)
 LDA #0
 ROL A
 STA xByteOffset+1

 LDX yCharacterOffset   \ Set X = yCharacterOffset
                        \
                        \ So X is the number of the first row in character
                        \ memory where we copy bitmap data from the top of the
                        \ column in the screen buffer
                        \
                        \ We use this an index into the rowToCharAddrLo and
                        \ rowsToDuplicate tables to ensure we copy the bitmap
                        \ data into the row with offset yCharacterOffset within
                        \ the character set
                        \
                        \ We increment X as we copy each character row, and set
                        \ it back to 0 when it reaches the end, so X iterates
                        \ through the following:
                        \
                        \   yCharacterOffset to 24
                        \
                        \ and then:
                        \
                        \   0 to yCharacterOffset - 1
                        \
                        \ as we work through the 24 rows to copy

 LDA #24                \ The landscape view contains 24 character rows, so set
 STA rowCounter         \ a row counter in rowCounter to iterate through each
                        \ row from 24 down to 1

.dcol1

 LDA rowToCharAddrLo,X  \ Set toAddr(1 0) = rowToCharAddr(Hi Lo)
 CLC                    \                                     + xByteOffset(1 0)
 ADC xByteOffset        \
 STA toAddr             \ Where rowToCharAddr(Hi Lo) is the address of the row
 LDA rowToCharAddrHi,X  \ with the character sets that corresponds to the screen
 ADC xByteOffset+1      \ buffer character row in X
 STA toAddr+1           \
                        \ So this gives us the address of the character within
                        \ the character set that corresponds to the offset given
                        \ by (xCharacterOffset, yCharacterOffset)

 JSR CopyToCharacter    \ Copy the eight-byte character block from the screen
                        \ bitmap in fromAddr(1 0) into the character definition
                        \ in toAddr(1 0)

 LDA rowsToDuplicate,X  \ Set A to the value from the rowsToDuplicate table for
                        \ character row X

 BEQ dcol2              \ If A is zero then we do not need to duplicate this row
                        \ in the character set, so jump to dcol2 to skip the
                        \ extra copy

                        \ A is non-zero so we need to duplicate this row in the
                        \ character set to enable a smooth switch between
                        \ character sets at the raster interrupt, so we now copy
                        \ the bitmap data into a second character definition in
                        \ the character set, at offset (A 0) from the first

 CLC                    \ Add A to the high byte of toAddr(1 0), so this does
 ADC toAddr+1           \ the followins:
 STA toAddr+1           \
                        \   toAddr(1 0) = toAddr(1 0) + (A 0)

 JSR CopyToCharacter    \ Copy the eight-byte character block from the screen
                        \ bitmap in fromAddr(1 0) into the character definition
                        \ in toAddr(1 0)

 LDA toAddr+1           \ We now revert toAddr(1 0) to its previous value by
 SEC                    \ subtracting (A 0)
 SBC rowsToDuplicate,X
 STA toAddr+1

.dcol2

 LDA fromAddr           \ Set fromAddr(1 0) = fromAddr(1 0) + 320
 CLC                    \
 ADC #&40               \ This moves down a character row in the screen buffer
 STA fromAddr           \ (as 40 characters of eight bytes each is 320 bytes)
 LDA fromAddr+1
 ADC #&01
 STA fromAddr+1

 INX                    \ Increment the character row in X

 CPX #25                \ If we just incremented X to 25, set X = 0 to jump up
 BCC dcol3              \ to the top of the column in character memory
 LDX #0

.dcol3

 DEC rowCounter         \ Decrement the row counter

 BNE dcol1              \ Loop back until we have copied all 24 rows

 RTS                    \ Return from the subroutine

\ ******************************************************************************
\
\       Name: ShowBufferRow
\       Type: Subroutine
\   Category: Screen buffer
\    Summary: Update the player's scrolling landscape view by copying an 8-pixel
\             high character row from the screen buffer into character memory
\
\ ------------------------------------------------------------------------------
\
\ Copies a row of screen buffer bitmap data, with the start of the row in the
\ screen buffer going into offset (xCharacterOffset, yCharacterOffset) of the
\ character set.
\
\ The row wraps around at the right edge of character memory so the start of
\ the row is from:
\
\  (xCharacterOffset, yCharacterOffset) to (39, yCharacterOffset)
\
\ and it then wraps around to go from:
\
\  (0, yCharacterOffset) to (xCharacterOffset - 1, yCharacterOffset) ???
\
\ ******************************************************************************

.ShowBufferRow

 LDA xCharacterOffset   \ Set xByteOffset(1 0) = xCharacterOffset * 8
 ASL A                  \
 ASL A                  \ This converts the offset in yCharacterOffset from
 ASL A                  \ character blocks into bytes (as each character block
 STA xByteOffset        \ contains eight bytes)
 LDA #0
 ROL A
 STA xByteOffset+1

 LDX yCharacterOffset   \ Set X = yCharacterOffset
                        \
                        \ So X is the number of the row that we want to copy
                        \ from the screen buffer to character memory
                        \
                        \ We use this an index into the rowToCharAddrLo and
                        \ rowsToDuplicate tables to ensure we copy the bitmap
                        \ data into the row with offset yCharacterOffset within
                        \ the character set

 LDY #0                 \ Set Y = 0 so the calls to CopyToCharacters and
                        \ CopyTo2Characters start by copying from fromAddr(1 0)
                        \ (as these routines copy from fromAddr(1 0) + Y)

 LDA rowToCharAddrLo,X  \ Set toAddr(1 0) = rowToCharAddr(Hi Lo)
 CLC                    \                                     + xByteOffset(1 0)
 ADC xByteOffset        \
 STA toAddr             \ Where rowToCharAddr(Hi Lo) is the address of the row
 LDA rowToCharAddrHi,X  \ with the character sets that corresponds to the screen
 ADC xByteOffset+1      \ buffer character row in X
 STA toAddr+1           \
                        \ So this gives us the address of the character within
                        \ the character set that corresponds to the offset given
                        \ by (xCharacterOffset, yCharacterOffset)

 LDA rowsToDuplicate,X  \ Set A to the value from the rowsToDuplicate table for
                        \ character row X

 BNE drow2              \ If A is non-zero then we need to duplicate this row in
                        \ the character set to enable a smooth switch between
                        \ character sets at the raster interrupt, so jump to
                        \ drow2 to copy the bitmap data into two places in the
                        \ character set

 LDA #40                \ Set X = 40 - xCharacterOffset
 SEC                    \
 SBC xCharacterOffset   \ So X is the number of characters on the row from the
 TAX                    \ origin at (xCharacterOffset, yCharacterOffset) to the
                        \ end of the character line

 JSR CopyToCharacters   \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in
                        \ toAddr(1 0), starting from the offset in Y

 LDX xCharacterOffset   \ Set X = xCharacterOffset
                        \
                        \ So X is the number of characters on the row from the
                        \ start of the character line to the origin at
                        \ (xCharacterOffset, yCharacterOffset)

 BEQ drow1              \ If X = 0 then we already copied an entire line as
                        \ there is no horizontal scroll, so jump to drow1 to
                        \ return from the subroutine

 LDA toAddr             \ Set toAddr(1 0) = toAddr(1 0) - 320
 SEC                    \
 SBC #&40               \ So we move the address back to the start of the
 STA toAddr             \ character line (as 40 characters of eight bytes each
 LDA toAddr+1           \ is 320 bytes)
 SBC #&01
 STA toAddr+1

 JSR CopyToCharacters   \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in
                        \ toAddr(1 0), starting from the offset in Y

.drow1

 RTS                    \ Return from the subroutine

.drow2

 STA duplicateOffset    \ Store the non-zero offset from the rowsToDuplicate
                        \ table in duplicateOffset, so we can use it as the high
                        \ byte of the offset to add to get the address of the
                        \ duplicate character definitions

 CLC                    \ Set toAddr2(1 0) = toAddr(1 0) + (duplicateOffset 0)
 ADC toAddr+1           \
 STA toAddr2+1          \ So toAddr2(1 0) points to the address of the duplicate
 LDA toAddr             \ set of characters
 STA toAddr2

 LDA #40                \ Set X = 40 - xCharacterOffset
 SEC                    \
 SBC xCharacterOffset   \ So X is the number of characters on the row from the
 TAX                    \ origin at (xCharacterOffset, yCharacterOffset) to the
                        \ end of the character line

 JSR CopyTo2Characters  \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in both
                        \ toAddr(1 0) and toAddr2(1 0), starting from the offset
                        \ in Y

 LDX xCharacterOffset   \ Set X = xCharacterOffset
                        \
                        \ So X is the number of characters on the row from the
                        \ start of the character line to the origin at
                        \ (xCharacterOffset, yCharacterOffset)

 BEQ drow3              \ If X = 0 then we already copied an entire line as
                        \ there is no horizontal scroll, so jump to drow3 to
                        \ return from the subroutine

 LDA toAddr             \ Set toAddr(1 0) = toAddr(1 0) - 320
 SEC                    \
 SBC #&40               \ So we move the address back to the start of the
 STA toAddr             \ character line (as 40 characters of eight bytes each
 STA toAddr2            \ is 320 bytes)
 LDA toAddr+1
 SBC #&01
 STA toAddr+1

 CLC                    \ Set toAddr2(1 0) = toAddr(1 0) + (duplicateOffset 0)
 ADC duplicateOffset    \
 STA toAddr2+1          \ So toAddr2(1 0) points to the address of the duplicate
                        \ set of characters

 JSR CopyTo2Characters  \ Copy X character blocks from the screen bitmap in
                        \ fromAddr(1 0) into the character definitions in both
                        \ toAddr(1 0) and toAddr2(1 0), starting from the offset
                        \ in Y

.drow3

 RTS                    \ Return from the subroutine

INCLUDE "library/c64/main/variable/duplicateoffset.asm"
INCLUDE "library/c64/main/subroutine/copyto2characters.asm"
INCLUDE "library/c64/main/subroutine/copytocharacters.asm"
INCLUDE "library/c64/main/subroutine/copytocharacter.asm"
INCLUDE "library/c64/main/subroutine/shownewlandscape.asm"

\ ******************************************************************************
\
\       Name: characterDelta
\       Type: Variable
\   Category: Graphics
\    Summary: The values to add to xCharacterOffset and yCharacterOffset when
\             panning the screen
\
\ ******************************************************************************

.characterDelta

 EQUB 39                \ Direction 0 = 39 (pan right, scroll left)
 EQUB 0                 \ Direction 1 =  0 (pan left, scroll right)
 EQUB 0                 \ Direction 2 =  0 (pan up, scroll down)
 EQUB 23                \ Direction 3 = 23 (pan down, scroll up)

\ ******************************************************************************
\
\       Name: screenDelta
\       Type: Variable
\   Category: Graphics
\    Summary: The values to add to xScreenOffset and yScreenOffset when panning
\             the screen
\
\ ******************************************************************************

.screenDelta

 EQUB 1                 \ Direction 0 =  1 (pan right, scroll left)
 EQUB -1                \ Direction 1 = -1 (pan left, scroll right)
 EQUB -1                \ Direction 2 = -1 (pan up, scroll down)
 EQUB 1                 \ Direction 3 =  1 (pan down, scroll up)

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
INCLUDE "library/c64/main/subroutine/drawsights.asm"
INCLUDE "library/c64/main/variable/xsightsspritehi.asm"

 EQUB &3F, &CF, &F3, &FC, &40, &10, &04, &01    \ These bytes appear to be
 EQUB &80, &20, &08, &02, &00, &00, &00, &FB    \ unused
 EQUB &02, &02, &02, &02, &02, &FB, &00, &00    \
 EQUB &00, &02, &02, &01, &00, &00, &00, &00    \ These values are workspace
 EQUB &00, &01, &02, &02, &80                   \ noise and have no meaning

INCLUDE "library/c64/main/subroutine/removesights.asm"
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
INCLUDE "library/common/main/variable/xpolygonleft.asm"

 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ These bytes appear to be
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ unused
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
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00

INCLUDE "library/common/main/variable/xpolygonright.asm"

 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ These bytes appear to be
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ unused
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
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00
 EQUB &00, &00, &00, &00, &00, &00, &00, &00

INCLUDE "library/common/main/variable/stripdata.asm"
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
\       Name: bccOffset
\       Type: Variable
\   Category: Graphics
\    Summary: ???
\
\ ******************************************************************************

.bccOffset

 EQUB char3 - char2 - 2 \ Direction 0 = BCC char3 (pan right, scroll left)
 EQUB char4 - char2 - 2 \ Direction 1 = BCC char4 (pan left, scroll right)
 EQUB char6 - char2 - 2 \ Direction 2 = BCC char6 (pan up, scroll down)
 EQUB char5 - char2 - 2 \ Direction 3 = BCC char5 (pan down, scroll up)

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
\       Name: yStoreUpCharacter
\       Type: Variable
\   Category: Graphics
\    Summary: Temporary storage for the character number of the line above in
\             the ScrollCharacters routine
\
\ ******************************************************************************

.yStoreUpCharacter

 EQUB 0      

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 1 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the landscape view by updating the character numbers in
\             screen memory
\
\ ******************************************************************************

.ScrollCharacters

 LDA xScreenOffset      \ Set A = xScreenOffset * 5
 ASL A                  \
 ASL A                  \ The addition works because xScreenOffset < 40, so we
 ADC xScreenOffset      \ know bit 6 is clear and the second ASL A will
                        \ therefore clear the C flag for the addition to work

 EOR #&FF               \ Set X = 200 + (~A + C)
 SEC                    \       = 200 + (~A + 1)
 ADC #200               \       = 200 - A
 TAX                    \       = 200 - (xScreenOffset * 5)
                        \       = (40 - xScreenOffset) * 5
                        \
                        \ xScreenOffset is in the range 0 to 39, so this sets
                        \ X to a multiple of 5 in the range 5 to 200, where:
                        \
                        \   * X = 5 when xScreenOffset is 39
                        \
                        \   * X = 10 when xScreenOffset is 38
                        \
                        \   * X = 15 when xScreenOffset is 37
                        \
                        \   ...
                        \
                        \   * X = 190 when xScreenOffset is 2
                        \
                        \   * X = 195 when xScreenOffset is 1
                        \
                        \   * X = 200 when xScreenOffset is 0
                        \
                        \ We use this to modify the code below to implement a
                        \ two-stage fill for each character set

 STX LB004              \ Store the result in LB004 so we can retrieve it later

 CPX #200               \ If X >= 200 then jump to char1 to skip the following
 BCS char1              \ code modifications, as we know xScreenOffset is 0 and
                        \ we therefore don't need to modify the code to change
                        \ the character number in column xScreenOffset

                        \ If we get here then C is in the range 5 to 195

 LDA #LO(-39)           \ Modify the operand of one of the ADC #1 instructions
 STA char8+1-5,X        \ in the batch at char8 to ADC #-39, at the following
                        \ position:
                        \
                        \   * Modify the first ADC when xScreenOffset is 39
                        \
                        \   * Modify the second ADC when xScreenOffset is 38
                        \
                        \   * Modify the third ADC when xScreenOffset is 37
                        \
                        \   ...
                        \
                        \   * Modify the penultimate ADC when xScreenOffset is 2
                        \
                        \   * Modify the last ADC when xScreenOffset is 1
                        \
                        \ This works because X is a multiple of five, and each
                        \ of the ADC/STA pairs in the batch at char8 takes up
                        \ five bytes
                        \
                        \ To be more explicit, char8 is at address &B076, so
                        \ when X = 5, the address calculation is this:
                        \
                        \   char8+1 - 5 + X = &B076 + 1 - 5 + 5
                        \                   = &B077
                        \                   = operand of first ADC at char8
                        \
                        \   char8+1 - 5 + 195 = &B076 + 1 - 5 + 196
                        \                     = &B135
                        \                     = operand of last ADC at char8
                        \
                        \ The ADC #-39 instruction is inserted at the point
                        \ where we want the sequence of numbers in the character
                        \ row to jump back to the start of the 40-number
                        \ sequence, so if we want to insert a sequence like
                        \ this:
                        \
                        \   5 6 7 8 9 10 ... 35 36 37 38 39 0 1 2 3 4
                        \
                        \ then the ADC #-39 instruction will inserted between
                        \ the 39 and the 0, because xScreenOffset = 5

 STA char16+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char16

 STA char24+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char24

 STA char32+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char32

 STA char40+1-5,X       \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char40

 CPX #195               \ If X >= 195 then jump to char1 to skip the following
 BCS char1              \ code modifications

                        \ If we get here then C is in the range 5 to 190, so we
                        \ didn't just modify the last ADC in the batch

 LDA #0                 \ Modify the operand of the next ADC #1 instruction
 STA char8+1,X          \ after the instruction that we modified above, changing
                        \ the instruction to ADC #0
                        \
                        \ This ensures that the sequence of numbers continues
                        \ correctly, because the ADC#-39 will set the C flag and
                        \ we therefore need the next ADC instruction to add 0
                        \ rather than 1 (as the latter would actually add 2 with
                        \ the set C flag)

 STA char16+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char16

 STA char24+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char24

 STA char32+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char32

 STA char40+1,X         \ Apply the same modification to the batch of ADC/STA
                        \ instructions at char40

.char1

 LDY lastPanKeyPressed  \ Set Y to the direction of the last pan key that was
                        \ pressed (which may not still be held down)
                        \
                        \ So this contains the direction of any scrolling that
                        \ we still need to apply, as follows:
                        \
                        \   * 0 = pan right
                        \
                        \   * 1 = pan left
                        \
                        \   * 2 = pan up
                        \
                        \   * 3 = pan down

 LDA bccOffset,Y        \ Set A to the value from the bccOffset table for the
                        \ scroll direction in Y, which we use to modify the
                        \ destinations of the BCC instructions at char2, char10,
                        \ char18, char26 and char34

 STA char2+1            \ Modify the BCC instruction at char2

 STA char10+1           \ Modify the BCC instruction at char10

 STA char18+1           \ Modify the BCC instruction at char18

 STA char26+1           \ Modify the BCC instruction at char26

 STA char34+1           \ Modify the BCC instruction at char34

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 2 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 4
\
\ ******************************************************************************

                        \ We now populate all five screen strips with character
                        \ numbers, starting with screen strip 4

 LDX #40                \ We skip the very first character row in screen memory
                        \ as that contains the energy icon and scanner row, so
                        \ set X to the offset of the first character on the
                        \ second row, to denote the row on which we start
                        \
                        \ Throughout the following, X contains the offset within
                        \ the screen strip of the start of the row in character
                        \ memory that we are currently filling with numbers

 LDY panUpStartChar     \ Set Y to the character number that we use as the new
                        \ starting point if we are panning up, which is either
                        \ zero or the number we stored in the previous call to
                        \ this routine (this value is only used if we are
                        \ panning up, otherwise it is ignored)

 NOP                    \ These two instructions don't appear to have any
 NOP                    \ effect, so perhaps they're left over from debugging

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char2

 BCC char7              \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char3 (pan right, scroll left)
                        \
                        \   * BCC char4 (pan left, scroll right)
                        \
                        \   * BCC char5 (pan down, scroll up)
                        \
                        \   * BCC char6 (pan up, scroll down)
                        \
                        \ Each of these destinations sets A to the character
                        \ number that we need to place at the start of the row
                        \ we are filling, i.e. the row that starts at offset X
                        \ within the screen strip
                        \
                        \ The character number currently at the start of the row
                        \ is in location screenStrip4 + X, so the following code
                        \ sets A to the number that we want to change the start
                        \ of the row to in order to scroll the screen in the
                        \ correct direction, and char7 then stores this number
                        \ at the start of the row and fills the rest of the row
                        \ with ascending numbers, jumping back to the start of
                        \ the count at the ADC#-39 instruction that we modified
                        \ above
                        \
                        \ The original value of BCC char7 is never used
                        \
                        \ We only ever get here when the C flag is clear, so
                        \ this instruction is effectively a JMP

.char3

                        \ The instruction at char2 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip4+1,X   \ We are panning right so we need to move the character
                        \ numbers in character memory to the left, which we
                        \ do by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number at
                        \ offset X + 1, which is the number to the right of the
                        \ character number at the start of row
                        \
                        \ So set A to the character number at offset X + 1 for
                        \ us to use in char7 below

 JMP char7              \ Jump to char7 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char4

                        \ The instruction at char2 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip4+39,X  \ We are panning left so we need to move the character
                        \ numbers in character memory to the right, which we
                        \ do by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number at
                        \ offset X + 39, which is the number at the end of row
                        \ (as we scroll the number line so that it wraps around
                        \ on itself)
                        \
                        \ So set A to the character number at offset X + 39 for
                        \ us to use in char7 below

 JMP char7              \ Jump to char7 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char5

                        \ The instruction at char2 branches here when we are
                        \ panning down with the screen scrolling up

 LDA screenStrip4+40,X  \ We are panning down so we need to move the character
                        \ numbers in character memory up by a row, which we do
                        \ by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number at
                        \ offset X + 40, which is the number in the line below
                        \ the character number at the start of row
                        \
                        \ So set A to the character number at offset X + 40 for
                        \ us to use in char7 below

 JMP char7              \ Jump to char7 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char6

                        \ The instruction at char2 branches here when we are
                        \ panning up with the screen scrolling down

 TYA                    \ We are panning up so we need to move the character
                        \ numbers in character memory down by a row, which we do
                        \ by setting the character number at the start of the
                        \ row (i.e. at offset X) to the character number in Y,
                        \ which is the number in the line above the character
                        \ number at the start of row (and which we set in the
                        \ previous call to the routine)
                        \
                        \ So set A to the character number in Y for us to use in
                        \ char7 below

 LDY screenStrip4,X     \ Set Y to the character number we are about to replace,
                        \ which will contain the number we can use for the value
                        \ of the "character above" in the next screen strip ???

.char7

 STA screenStrip4,X     \ Set the X-th character number to the new number for
                        \ this position in the character row, which we just set
                        \ depending on the scroll direction

.char8

 ADC #1                 \ We now fill the rest of the character row with
 STA screenStrip4+1,X   \ ascending character numbers, jumping back to the start
 ADC #1                 \ of the sequence when we reach the ADC #-39 instruction
 STA screenStrip4+2,X   \ that we modified above
 ADC #1
 STA screenStrip4+3,X
 ADC #1
 STA screenStrip4+4,X
 ADC #1
 STA screenStrip4+5,X
 ADC #1
 STA screenStrip4+6,X
 ADC #1
 STA screenStrip4+7,X
 ADC #1
 STA screenStrip4+8,X
 ADC #1
 STA screenStrip4+9,X
 ADC #1
 STA screenStrip4+10,X
 ADC #1
 STA screenStrip4+11,X
 ADC #1
 STA screenStrip4+12,X
 ADC #1
 STA screenStrip4+13,X
 ADC #1
 STA screenStrip4+14,X
 ADC #1
 STA screenStrip4+15,X
 ADC #1
 STA screenStrip4+16,X
 ADC #1
 STA screenStrip4+17,X
 ADC #1
 STA screenStrip4+18,X
 ADC #1
 STA screenStrip4+19,X
 ADC #1
 STA screenStrip4+20,X
 ADC #1
 STA screenStrip4+21,X
 ADC #1
 STA screenStrip4+22,X
 ADC #1
 STA screenStrip4+23,X
 ADC #1
 STA screenStrip4+24,X
 ADC #1
 STA screenStrip4+25,X
 ADC #1
 STA screenStrip4+26,X
 ADC #1
 STA screenStrip4+27,X
 ADC #1
 STA screenStrip4+28,X
 ADC #1
 STA screenStrip4+29,X
 ADC #1
 STA screenStrip4+30,X
 ADC #1
 STA screenStrip4+31,X
 ADC #1
 STA screenStrip4+32,X
 ADC #1
 STA screenStrip4+33,X
 ADC #1
 STA screenStrip4+34,X
 ADC #1
 STA screenStrip4+35,X
 ADC #1
 STA screenStrip4+36,X
 ADC #1
 STA screenStrip4+37,X
 ADC #1
 STA screenStrip4+38,X
 ADC #1
 STA screenStrip4+39,X

 TXA                    \ Set X = X + 40
 CLC                    \
 ADC #40                \ So X is now the offset within the screen strip of the
 TAX                    \ next character row

 CPX #200               \ If X >= 200 then jump to char9 to move on to the next
 BCS char9              \ screen strip, as we have finished filling this one

 JMP char2              \ Otherwise loop back to char2 to populate the next row
                        \ of this screen strip with ascending character numbers

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 3 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 3
\
\ ******************************************************************************

.char9

                        \ We now move on to populating screen strip 3 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char10

 BCC char15             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char11 (pan right, scroll left)
                        \
                        \   * BCC char12 (pan left, scroll right)
                        \
                        \   * BCC char13 (pan down, scroll up)
                        \
                        \   * BCC char14 (pan up, scroll down)

.char11

                        \ The instruction at char10 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip3+1,X   \ Set A to the character number to the right of offset X

 JMP char15             \ Jump to char15 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char12

                        \ The instruction at char10 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip3+39,X  \ Set A to the character number at the end of the row

 JMP char15             \ Jump to char15 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char13

                        \ The instruction at char10 branches here when we are
                        \ panning down with the screen scrolling up

 LDA screenStrip3+40,X  \ Set A to the character number from the row below

 JMP char15             \ Jump to char15 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char14

                        \ The instruction at char10 branches here when we are
                        \ panning up with the screen scrolling down

 TYA                    \ Set A to the "character above" number that we set
                        \ when filling the previous strip

 LDY screenStrip3,X     \ Set Y to the character number we are about to replace,
                        \ which will contain the number we can use for the value
                        \ of the "character above" in the next screen strip

.char15

 STA screenStrip3,X     \ Set the X-th character number to the new number for
                        \ this position in the character row, which we just set
                        \ depending on the scroll direction

.char16

 ADC #1                 \ We now fill the rest of the character row with
 STA screenStrip3+1,X   \ ascending character numbers, jumping back to the start
 ADC #1                 \ of the sequence when we reach the ADC #-39 instruction
 STA screenStrip3+2,X   \ that we modified above
 ADC #1
 STA screenStrip3+3,X
 ADC #1
 STA screenStrip3+4,X
 ADC #1
 STA screenStrip3+5,X
 ADC #1
 STA screenStrip3+6,X
 ADC #1
 STA screenStrip3+7,X
 ADC #1
 STA screenStrip3+8,X
 ADC #1
 STA screenStrip3+9,X
 ADC #1
 STA screenStrip3+10,X
 ADC #1
 STA screenStrip3+11,X
 ADC #1
 STA screenStrip3+12,X
 ADC #1
 STA screenStrip3+13,X
 ADC #1
 STA screenStrip3+14,X
 ADC #1
 STA screenStrip3+15,X
 ADC #1
 STA screenStrip3+16,X
 ADC #1
 STA screenStrip3+17,X
 ADC #1
 STA screenStrip3+18,X
 ADC #1
 STA screenStrip3+19,X
 ADC #1
 STA screenStrip3+20,X
 ADC #1
 STA screenStrip3+21,X
 ADC #1
 STA screenStrip3+22,X
 ADC #1
 STA screenStrip3+23,X
 ADC #1
 STA screenStrip3+24,X
 ADC #1
 STA screenStrip3+25,X
 ADC #1
 STA screenStrip3+26,X
 ADC #1
 STA screenStrip3+27,X
 ADC #1
 STA screenStrip3+28,X
 ADC #1
 STA screenStrip3+29,X
 ADC #1
 STA screenStrip3+30,X
 ADC #1
 STA screenStrip3+31,X
 ADC #1
 STA screenStrip3+32,X
 ADC #1
 STA screenStrip3+33,X
 ADC #1
 STA screenStrip3+34,X
 ADC #1
 STA screenStrip3+35,X
 ADC #1
 STA screenStrip3+36,X
 ADC #1
 STA screenStrip3+37,X
 ADC #1
 STA screenStrip3+38,X
 ADC #1
 STA screenStrip3+39,X

 TXA                    \ Set X = X + 40
 CLC                    \
 ADC #40                \ So X is now the offset within the screen strip of the
 TAX                    \ next character row

 CPX #200               \ If X >= 200 then jump to char17 to move on to the next
 BCS char17             \ screen strip, as we have finished filling this one

 JMP char10             \ Otherwise loop back to char10 to populate the next row
                        \ of this screen strip with ascending character numbers

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 4 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Update character memory with the new parts of the screen from the
\             screen buffer and update the raster lines for the scrolled screen
\
\ ******************************************************************************

.char17

 STY yStoreUpCharacter  \ Store the value of Y in yStoreUpCharacter so we can
                        \ restore it after the following subroutine calls

 JSR ShowScreenBuffer-2 \ Update the player's scrolling landscape view by
                        \ copying the relevant parts of the screen buffer into
                        \ character memory for the pan in lastPanKeyPressed

 JSR SetupRasterLines   \ Calculate the raster interrupt lines for switching
                        \ between the five character sets

 LDY yStoreUpCharacter  \ Retrieve the value of Y that we stored above, so it
                        \ contains the number of the "character above" once
                        \ again

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 5 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 2
\
\ ******************************************************************************

                        \ We now move on to populating screen strip 2 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char18

 BCC char23             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char19 (pan right, scroll left)
                        \
                        \   * BCC char20 (pan left, scroll right)
                        \
                        \   * BCC char21 (pan down, scroll up)
                        \
                        \   * BCC char22 (pan up, scroll down)

.char19

                        \ The instruction at char18 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip2+1,X   \ Set A to the character number to the right of offset X

 JMP char23             \ Jump to char23 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char20

                        \ The instruction at char18 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip2+39,X  \ Set A to the character number at the end of the row

 JMP char23             \ Jump to char23 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char21

 LDA screenStrip2+40,X
 JMP char23

.char22

 TYA
 LDY screenStrip2,X

.char23

 STA screenStrip2,X

.char24

 ADC #1
 STA screenStrip2+1,X
 ADC #1
 STA screenStrip2+2,X
 ADC #1
 STA screenStrip2+3,X
 ADC #1
 STA screenStrip2+4,X
 ADC #1
 STA screenStrip2+5,X
 ADC #1
 STA screenStrip2+6,X
 ADC #1
 STA screenStrip2+7,X
 ADC #1
 STA screenStrip2+8,X
 ADC #1
 STA screenStrip2+9,X
 ADC #1
 STA screenStrip2+10,X
 ADC #1
 STA screenStrip2+11,X
 ADC #1
 STA screenStrip2+12,X
 ADC #1
 STA screenStrip2+13,X
 ADC #1
 STA screenStrip2+14,X
 ADC #1
 STA screenStrip2+15,X
 ADC #1
 STA screenStrip2+16,X
 ADC #1
 STA screenStrip2+17,X
 ADC #1
 STA screenStrip2+18,X
 ADC #1
 STA screenStrip2+19,X
 ADC #1
 STA screenStrip2+20,X
 ADC #1
 STA screenStrip2+21,X
 ADC #1
 STA screenStrip2+22,X
 ADC #1
 STA screenStrip2+23,X
 ADC #1
 STA screenStrip2+24,X
 ADC #1
 STA screenStrip2+25,X
 ADC #1
 STA screenStrip2+26,X
 ADC #1
 STA screenStrip2+27,X
 ADC #1
 STA screenStrip2+28,X
 ADC #1
 STA screenStrip2+29,X
 ADC #1
 STA screenStrip2+30,X
 ADC #1
 STA screenStrip2+31,X
 ADC #1
 STA screenStrip2+32,X
 ADC #1
 STA screenStrip2+33,X
 ADC #1
 STA screenStrip2+34,X
 ADC #1
 STA screenStrip2+35,X
 ADC #1
 STA screenStrip2+36,X
 ADC #1
 STA screenStrip2+37,X
 ADC #1
 STA screenStrip2+38,X
 ADC #1
 STA screenStrip2+39,X

 TXA
 CLC
 ADC #40
 TAX

 CPX #200
 BCS char25

 JMP char18

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 6 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 1
\
\ ******************************************************************************

.char25

                        \ We now move on to populating screen strip 1 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char26

 BCC char31             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char27 (pan right, scroll left)
                        \
                        \   * BCC char28 (pan left, scroll right)
                        \
                        \   * BCC char29 (pan down, scroll up)
                        \
                        \   * BCC char30 (pan up, scroll down)

.char27

                        \ The instruction at char26 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip1+1,X   \ Set A to the character number to the right of offset X

 JMP char31             \ Jump to char31 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char28

                        \ The instruction at char26 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip1+39,X  \ Set A to the character number at the end of the row

 JMP char31             \ Jump to char31 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char29

 LDA screenStrip1+40,X
 JMP char31

.char30

 TYA
 LDY screenStrip1,X

.char31

 STA screenStrip1,X

.char32

 ADC #1
 STA screenStrip1+1,X
 ADC #1
 STA screenStrip1+2,X
 ADC #1
 STA screenStrip1+3,X
 ADC #1
 STA screenStrip1+4,X
 ADC #1
 STA screenStrip1+5,X
 ADC #1
 STA screenStrip1+6,X
 ADC #1
 STA screenStrip1+7,X
 ADC #1
 STA screenStrip1+8,X
 ADC #1
 STA screenStrip1+9,X
 ADC #1
 STA screenStrip1+10,X
 ADC #1
 STA screenStrip1+11,X
 ADC #1
 STA screenStrip1+12,X
 ADC #1
 STA screenStrip1+13,X
 ADC #1
 STA screenStrip1+14,X
 ADC #1
 STA screenStrip1+15,X
 ADC #1
 STA screenStrip1+16,X
 ADC #1
 STA screenStrip1+17,X
 ADC #1
 STA screenStrip1+18,X
 ADC #1
 STA screenStrip1+19,X
 ADC #1
 STA screenStrip1+20,X
 ADC #1
 STA screenStrip1+21,X
 ADC #1
 STA screenStrip1+22,X
 ADC #1
 STA screenStrip1+23,X
 ADC #1
 STA screenStrip1+24,X
 ADC #1
 STA screenStrip1+25,X
 ADC #1
 STA screenStrip1+26,X
 ADC #1
 STA screenStrip1+27,X
 ADC #1
 STA screenStrip1+28,X
 ADC #1
 STA screenStrip1+29,X
 ADC #1
 STA screenStrip1+30,X
 ADC #1
 STA screenStrip1+31,X
 ADC #1
 STA screenStrip1+32,X
 ADC #1
 STA screenStrip1+33,X
 ADC #1
 STA screenStrip1+34,X
 ADC #1
 STA screenStrip1+35,X
 ADC #1
 STA screenStrip1+36,X
 ADC #1
 STA screenStrip1+37,X
 ADC #1
 STA screenStrip1+38,X
 ADC #1
 STA screenStrip1+39,X

 TXA
 CLC
 ADC #40
 TAX

 CPX #200
 BCS char33

 JMP char26

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 7 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Scroll the contents of screen strip 0
\
\ ******************************************************************************

.char33

                        \ We now move on to populating screen strip 0 with
                        \ character numbers, using the same approach as for
                        \ screen strip 4 (so see above for a more detailed
                        \ analysis)

 LDX #0                 \ Set X = 0 to use as the character offset, so we start
                        \ filling from the beginning of the screen strip

 CLC                    \ Clear the C flag so the BCC below is effectively a JMP
                        \ instruction

.char34

 BCC char39             \ This instruction is modified depending on the scroll
                        \ direction, as follows:
                        \
                        \   * BCC char35 (pan right, scroll left)
                        \
                        \   * BCC char36 (pan left, scroll right)
                        \
                        \   * BCC char37 (pan down, scroll up)
                        \
                        \   * BCC char38 (pan up, scroll down)

.char35

                        \ The instruction at char34 branches here when we are
                        \ panning right with the screen scrolling left

 LDA screenStrip0+1,X   \ Set A to the character number to the right of offset X

 JMP char39             \ Jump to char39 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char36

                        \ The instruction at char34 branches here when we are
                        \ panning left with the screen scrolling right

 LDA screenStrip0+39,X  \ Set A to the character number at the end of the row

 JMP char39             \ Jump to char39 to store the character number in A in
                        \ offset X within the character number row we are
                        \ scrolling

.char37

 LDA screenStrip0+40,X
 JMP char39

.char38

 TYA
 LDY screenStrip0,X

.char39

 STA screenStrip0,X

.char40

 ADC #1
 STA screenStrip0+1,X
 ADC #1
 STA screenStrip0+2,X
 ADC #1
 STA screenStrip0+3,X
 ADC #1
 STA screenStrip0+4,X
 ADC #1
 STA screenStrip0+5,X
 ADC #1
 STA screenStrip0+6,X
 ADC #1
 STA screenStrip0+7,X
 ADC #1
 STA screenStrip0+8,X
 ADC #1
 STA screenStrip0+9,X
 ADC #1
 STA screenStrip0+10,X
 ADC #1
 STA screenStrip0+11,X
 ADC #1
 STA screenStrip0+12,X
 ADC #1
 STA screenStrip0+13,X
 ADC #1
 STA screenStrip0+14,X
 ADC #1
 STA screenStrip0+15,X
 ADC #1
 STA screenStrip0+16,X
 ADC #1
 STA screenStrip0+17,X
 ADC #1
 STA screenStrip0+18,X
 ADC #1
 STA screenStrip0+19,X
 ADC #1
 STA screenStrip0+20,X
 ADC #1
 STA screenStrip0+21,X
 ADC #1
 STA screenStrip0+22,X
 ADC #1
 STA screenStrip0+23,X
 ADC #1
 STA screenStrip0+24,X
 ADC #1
 STA screenStrip0+25,X
 ADC #1
 STA screenStrip0+26,X
 ADC #1
 STA screenStrip0+27,X
 ADC #1
 STA screenStrip0+28,X
 ADC #1
 STA screenStrip0+29,X
 ADC #1
 STA screenStrip0+30,X
 ADC #1
 STA screenStrip0+31,X
 ADC #1
 STA screenStrip0+32,X
 ADC #1
 STA screenStrip0+33,X
 ADC #1
 STA screenStrip0+34,X
 ADC #1
 STA screenStrip0+35,X
 ADC #1
 STA screenStrip0+36,X
 ADC #1
 STA screenStrip0+37,X
 ADC #1
 STA screenStrip0+38,X
 ADC #1
 STA screenStrip0+39,X

 TXA
 CLC
 ADC #40
 TAX

 CPX #200
 BCS char41

 JMP char34

\ ******************************************************************************
\
\       Name: ScrollCharacters (Part 8 of 8)
\       Type: Subroutine
\   Category: Graphics
\    Summary: Revert modifications and set variables for the next scroll
\
\ ******************************************************************************

.char41

 LDA #1                 \ ???

 LDX LB004              \ Set X = (40 - xScreenOffset) * 5
                        \
                        \ As we stored the result of this calculation at the
                        \ start of the routine

 CPX #200
 BCS char42

 STA char8+1-5,X
 STA char16+1-5,X
 STA char24+1-5,X
 STA char32+1-5,X
 STA char40+1-5,X

 CPX #195
 BCS char42

 STA char8+1,X
 STA char16+1,X
 STA char24+1,X
 STA char32+1,X
 STA char40+1,X

.char42

 LDX yScreenOffset      \ Set A to the character number at the start of the
 LDA startCharacter,X   \ yScreenOffset character row in the character memory
                        \ for the unscrolled game screen

 CLC                    \ Add xScreenOffset to get the character number at the
 ADC xScreenOffset      \ screen offset of (xScreenOffset, yScreenOffset)

 STA panUpStartChar     \ Store the result in panUpStartChar so we can use it in
                        \ the next call to this routine in the event that we are
                        \ panning up

 RTS                    \ Return from the subroutine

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
