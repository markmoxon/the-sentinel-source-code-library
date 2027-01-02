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

 EQUB &FF, &00, &00, &00, &00, &00, &00, &00    \ These bytes appear to be
 EQUB &C0, &C0, &C0, &C0, &04, &04, &04, &04    \ unused and contain workspace
 EQUB &00, &00, &00, &64, &00, &00, &00, &FF    \ noise left over from the
 EQUB &00, &00, &00, &00, &00, &00, &00, &00    \ assembly process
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
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ unused and contain workspace
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ noise left over from the
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ assembly process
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
 EQUB &00, &FF, &FF, &00, &00, &FF, &BF, &00
 EQUB &00

INCLUDE "library/c64/main/subroutine/cachetileangles.asm"
INCLUDE "library/c64/main/subroutine/settileviewangles.asm"
INCLUDE "library/c64/main/subroutine/fillrowbuffers.asm"
INCLUDE "library/c64/main/subroutine/fillcolumnbuffers.asm"

 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ These bytes appear to be
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ unused and contain workspace
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ noise left over from the
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ assembly process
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
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
 EQUB &FF, &00, &00, &FF, &FF, &00, &40, &FF
 EQUB &FF

INCLUDE "library/c64/main/variable/rowtocharaddrlo.asm"

 EQUB &FF, &FF          \ These bytes appear to be unused and contain workspace
 EQUB &FF, &FF          \ noise left over from the assembly process
 EQUB &FF, &FF
 EQUB &FF

INCLUDE "library/c64/main/variable/rowtocharaddrhi.asm"

 EQUB &00, &00          \ These bytes appear to be unused
 EQUB &00, &00
 EQUB &00, &00
 EQUB &00

INCLUDE "library/c64/main/variable/rowstoduplicate.asm"

 EQUB &FF, &FF          \ These bytes appear to be unused and contain workspace
 EQUB &FF, &FF          \ noise left over from the assembly process
 EQUB &FF, &FF
 EQUB &FF

INCLUDE "library/c64/main/variable/startcharacter.asm"

 EQUB &00, &00, &00, &08, &00, &00, &00, &FE    \ These bytes appear to be
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ unused and contain workspace
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ noise left over from the
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ assembly process
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &00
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
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ unused and contain workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise left over from the
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ assembly process
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF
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
\       Name: colour2
\       Type: Variable
\   Category: Graphics
\    Summary: Storage for the physical colour number when setting the palette in
\             the SetColourPalette routine
\
\ ******************************************************************************

.colour2

 EQUB 0

INCLUDE "library/common/main/variable/colourpalettes.asm"
INCLUDE "library/common/main/subroutine/ditherscreenbuffer.asm"

\ ******************************************************************************
\
\       Name: randomGenerator2
\       Type: Variable
\   Category: Screen buffer
\    Summary: The low byte of the 24-bit generator in randomGenerator2(2 1 0)
\             that's used when dithering the screen buffer onto the screen
\
\ ******************************************************************************

.randomGenerator2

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
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ unused and contain workspace
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ noise left over from the
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ assembly process
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF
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
\       Name: colourPixelByte
\       Type: Variable
\   Category: Text
\    Summary: A table that maps logical colours 0 to 3 to a four-pixel byte in
\             that colour
\
\ ******************************************************************************

.colourPixelByte

 EQUB %00000000         \ Four pixels of colour 0

 EQUB %01010101         \ Four pixels of colour 1

 EQUB %10101010         \ Four pixels of colour 2

 EQUB %11111111         \ Four pixels of colour 3

\ ******************************************************************************
\
\       Name: multiByteVDU
\       Type: Variable
\   Category: Text
\    Summary: The non-zero number of the multi-byte VDU command being processed
\             by HandleOSWRCH (zero indicates no command is being processed)
\
\ ******************************************************************************

.multiByteVDU

 EQUB 0

\ ******************************************************************************
\
\       Name: multiByteVDUCount
\       Type: Variable
\   Category: Text
\    Summary: The number of arguments that have been processed in the multi-byte
\             VDU command currently being processed by HandleOSWRCH
\
\ ******************************************************************************

.multiByteVDUCount

 EQUB 0

\ ******************************************************************************
\
\       Name: HandleOSWRCH (Part 1 of 6)
\       Type: Subroutine
\   Category: Text
\    Summary: Implement the BBC Micro operating system's OSWRCH call to write a
\             character
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   The character to write:
\
\                         * A VDU command number from the range of supported
\                           commands:
\
\                           * 4 = print text at the text cursor
\                           * 5 = print text at the graphics cursor
\                           * 8 = move the text cursor left by one character
\                           * 9 = move the text cursor right by one character
\                           * 10 = print a line feed
\                           * 13 = print a carriage return
\                           * 17 = set the text background colour
\                           * 18 = set the graphics foreground/background colour
\                           * 25 = move the graphics cursor
\                           * 31 = move the text cursor
\
\                           Other VDU commands in the range 0 to 31 are ignored
\
\                         * An argument for an multi-byte VDU command that has
\                           already been started with a previous call to OSWRCH
\                           (i.e. a VDU 17, 18, 25 or 31 command)
\
\                         * A printable ASCII character in the range 32 to 126
\
\                         * The delete character, 127
\
\ ******************************************************************************

.HandleOSWRCH

 STA characterOSWRCH    \ Set characterOSWRCH to the character we want to write

 STX xStoreOS           \ Store X in xStoreOS so it can be preserved across
                        \ calls to OSWRCH

 STY yStoreOS           \ Store Y in yStoreOS so it can be preserved across
                        \ calls to OSWRCH

 LDA multiByteVDU       \ Set A to the value of multiByteVDU, which will be
                        \ non-zero if we are in the process of writing a
                        \ multi-byte VDU command (in which case it will contain
                        \ the first byte of the VDU command, i.e. the command
                        \ number)

 BNE wrch1              \ If A is non-zero then jump to wrch1 to handle the
                        \ in-progress multi-byte VDU command

 LDA characterOSWRCH    \ Set A to the character we want to write

 JMP wrch11             \ Jump to wrch11 to print the character

\ ******************************************************************************
\
\       Name: HandleOSWRCH (Part 2 of 6)
\       Type: Subroutine
\   Category: Text
\    Summary: Process an in-progress multi-byte VDU command
\
\ ******************************************************************************

.wrch1

                        \ If we get here then we are already in the process of
                        \ writing a multi-byte VDU command (and this is not the
                        \ first call to OSWRCH for this command)
                        \
                        \ At this point A contains the first byte of the VDU
                        \ command, i.e. the command number

 INC multiByteVDUCount  \ Increment the value of multiByteVDUCount to indicate
                        \ that we are about to write the next argument for the
                        \ in-progress multi-byte VDU command

 CMP #25                \ If this is not a VDU 25 command (move the graphics
 BNE wrch3              \ cursor), jump to wrch3 to keep checking

                        \ If we get here then we are in the process of writing a
                        \ VDU 25 command of the form VDU 25, n, x; y;
                        \
                        \ This command sets the coordinates of the graphics
                        \ cursor to (x, y)
                        \
                        \ The semicolon indicates a 16-bit value that is passed
                        \ in two bytes, so the total number of argument bytes in
                        \ the VDU command is five
                        \
                        \ The Commodore 64 version of The Sentinel only contains
                        \ two VDU 25 commands:
                        \
                        \   * In vduShadowRear we use VDU 25, 0, 0; -4; to move
                        \     the graphics cursor up the screen by one pixel, to
                        \     print the rear character in drop shadow text
                        \
                        \   * In vduShadowFront we have VDU 25, 0, 0; 4; to move
                        \     the graphics cursor back down the screen by one
                        \     pixel, to print the front character in drop shadow
                        \     text
                        \
                        \ Because VDU commands take arguments in BBC Micro
                        \ screen units rather than pixels, the arguments -4 and
                        \ 4 map onto one pixel, so together these give an offset
                        \ of one vertical pixel between the front and rear
                        \ characters
                        \ 
                        \ As these are the only two uses of the VDU 25 command,
                        \ we can simplify this part of the handler by just
                        \ looking at the sign of the last argument (i.e. the
                        \ sign of the y-coordinate) and ignoring all the other
                        \ arguments
                        \
                        \ Because the 4 and -4 are 16-bit values with the low
                        \ byte first and then the high byte, we can simply check
                        \ bit 7 of last of the five argument bytes, and that
                        \ will give us the sign we need

 LDA multiByteVDUCount  \ If multiByteVDUCount <> 5 then we have not yet
 CMP #5                 \ recived all five arguments, so jump to wrch2 to return
 BNE wrch2              \ from the OSWRCH call as we don't care what the first
                        \ four arguments are

 LDA characterOSWRCH    \ This is the last of the five argument bytes, so store
 STA ySignVdu25         \ the value of the byte in ySignVdu25 so that when the
                        \ sign is negative, we can print text up the screen by
                        \ one pixel to implement the rear character in the drop
                        \ shadow

 JMP wrch9              \ Jump to wrch9 to finish processing the multi-byte VDU
                        \ command and return from the OSWRCH call

.wrch2

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch3

 CMP #31                \ If this is not a VDU 31 command (move the text
 BNE wrch5              \ cursor), jump to wrch5 to keep checking

                        \ If we get here then we are in the process of writing a
                        \ VDU 31 command of the form VDU 31, x, y
                        \
                        \ This command sets the coordinates of the text cursor
                        \ to (x, y)
                        \
                        \ We implement this by updating the values of the
                        \ xTextCursor and yTextCursor variables

 LDA multiByteVDUCount  \ If multiByteVDUCount = 2 then we are processing the
 CMP #2                 \ second argument, so jump to wrch4 to update the text
 BEQ wrch4              \ cursor's y-coordinate

 LDA characterOSWRCH    \ We are processing the first argument, so set the text
 ASL A                  \ cursor's x-coordinate as follows:
 STA xTextCursor        \
                        \   xTextCursor = x * 2
                        \
                        \ We multiply the argument by 2 because each on-screen
                        \ character is double-width and spans two character
                        \ blocks

 JMP wrch10             \ Jump to wrch10 to return from the OSWRCH call

.wrch4

 LDA characterOSWRCH    \ We are processing the second argument, so set the text
 STA yTextCursor        \ cursor's y-coordinate in yTextCursor to the argument

 JMP wrch9              \ Jump to wrch9 to finish processing the multi-byte VDU
                        \ command and return from the OSWRCH call

.wrch5

 CMP #18                \ If this is not a VDU 18 command (set the background
 BNE wrch8              \ colour), jump to wrch8 to keep checking

                        \ If we get here then we are in the process of writing a
                        \ VDU 18 command of the form VDU 18, 0, n
                        \
                        \ This command sets the foreground or background colour,
                        \ depending on bit 7 of n (if bit 7 is clear then we
                        \ set the foreground colour, if bit 7 is set then we set
                        \ the background colour, where the colour is given in
                        \ in bits 0 to 6 of the argument)
                        \
                        \ The first argument is always 0 in The Sentinel, as we
                        \ only ever want to set colours to be plotted directly
                        \ into the screen, rather than using OR or EOR, for
                        \ example

 LDA multiByteVDUCount  \ If multiByteVDUCount = 1 then we are processing the
 CMP #1                 \ first argument, which we can ignore as we know it's
 BEQ wrch10             \ zero, so jump to wrch10 to return from the OSWRCH call

 LDX characterOSWRCH    \ We are processing the second argument, so set X to the
                        \ colour number

 BPL wrch6              \ If bit 7 of the colour number is clear then jump to
                        \ wrch6 to set the foreground colour

                        \ If we get here then bit 7 of the colour number is set,
                        \ so we set the background colour to the colour number
                        \ in bits 0 to 6

 TXA                    \ Clear bit 7 of X to leave us with the colour number in
 AND #%01111111         \ X, which we use for the background
 TAX

 LDA colourPixelByte,X  \ Use the colourPixelByte table to set A to a four-pixel
                        \ byte in colour X

 STA graphicsBackground \ Set the graphics foreground colour to colour X

 LDX printTextAtCursor  \ If printTextAtCursor is not 5 then we are printing
 CPX #5                 \ text at the text cursor, so jump to wrch7 to finish
 BNE wrch7              \ processing the multi-byte VDU command and return
                        \ from the OSWRCH call

 STA backgroundColour   \ We are printing text at the graphics cursor, so set
                        \ the background colour that we use when drawing the
                        \ text to the graphics background colour

 JMP wrch9              \ Jump to wrch9 to finish processing the multi-byte VDU
                        \ command and return from the OSWRCH call

.wrch6

 LDA colourPixelByte,X  \ Use the colourPixelByte table to set A to a four-pixel
                        \ byte in colour X

 STA graphicsForeground \ Set the graphics foreground colour to colour X

 LDX printTextAtCursor  \ If printTextAtCursor is not 5 then we are printing
 CPX #5                 \ text at the text cursor, so jump to wrch7 to finish
 BNE wrch7              \ processing the multi-byte VDU command and return
                        \ from the OSWRCH call

 STA foregroundColour   \ We are printing text at the graphics cursor, so set
                        \ the foreground colour that we use when drawing the
                        \ text to the graphics foreground colour

.wrch7

 JMP wrch9              \ Jump to wrch9 to finish processing the multi-byte VDU
                        \ command and return from the OSWRCH call

.wrch8

 CMP #17                \ If this is not a VDU 17 command (set text background
 BNE wrch9              \ colour), jump to wrch9 to finish processing the
                        \ multi-byte VDU command and return from the OSWRCH call

                        \ If we get here then we are in the process of writing a
                        \ VDU 17 command of the form VDU 17, n
                        \
                        \ This command sets the text background colour, and bit
                        \ 7 is set in the argument with the colour number in
                        \ bits 0 to 6

 LDA characterOSWRCH    \ Set X to the argument with bit 7 clear to leave us
 AND #%01111111         \ with the colour number in X, which we use for the
 TAX                    \ background

 LDA colourPixelByte,X  \ Use the colourPixelByte table to set A to a four-pixel
                        \ byte in colour X

 STA textBackground     \ Set the text background colour to colour X

 LDX printTextAtCursor  \ If printTextAtCursor is not 4 then we are printing
 CPX #4                 \ text at the graphics cursor, so skip the next
 BNE wrch9              \ instruction

 STA backgroundColour   \ We are printing text at the text cursor, so set
                        \ the background colour that we use when drawing the
                        \ text to the text background colour

.wrch9

 LDA #0                 \ Set multiByteVDU to zero to indicate that we have 
 STA multiByteVDU       \ finished processing the multi-byte VDU command

.wrch10

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

\ ******************************************************************************
\
\       Name: HandleOSWRCH (Part 3 of 6)
\       Type: Subroutine
\   Category: Text
\    Summary: Process the first byte of a multi-byte VDU command
\
\ ******************************************************************************

.wrch11

                        \ We get here when multiByteVDU is zero and A contains
                        \ the character we want to write

 CMP #31                \ If this is a VDU 31 command (move the text cursor),
 BEQ wrch12             \ jump to wrch12

 CMP #18                \ If this is a VDU 18 command (set the foreground or
 BEQ wrch12             \ background colour), jump to wrch12

 CMP #25                \ If this is a VDU 25 command (move the graphics
 BEQ wrch12             \ cursor), jump to wrch12

 CMP #17                \ If this is not a VDU 17 command (set text background
 BNE wrch13             \ colour, jump to wrch13

.wrch12

                        \ If we get here then we are writing the first byte of
                        \ a VDU 17, 18, 25 or 31 command

 STA multiByteVDU       \ Store the first byte of the VDU command (i.e. the
                        \ non-zero command number) in multiByteVDU, so we can
                        \ pick up the arguments to the command on the next call
                        \ to OSWRCH

 LDA #0                 \ Set multiByteVDUCount = 0 to indicate that we haven't
 STA multiByteVDUCount  \ yet received any arguments of the multi-byte VDU
                        \ command

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

\ ******************************************************************************
\
\       Name: HandleOSWRCH (Part 4 of 6)
\       Type: Subroutine
\   Category: Text
\    Summary: Process a single byte VDU command
\
\ ******************************************************************************

.wrch13

 CMP #9                 \ If this is not a VDU 9 command, jump to wrch15 to keep
 BNE wrch15             \ checking

                        \ If we get here then we are processing a VDU 9 command
                        \
                        \ This command moves the text cursor forward one
                        \ character position, which we can do by incrementing
                        \ the x-coordinate of the text cursor (i.e. the column
                        \ number)

 LDA xTextCursor        \ Set A = xTextCursor + 2
 CLC                    \
 ADC #2                 \ We add 2 to xTextCursor because each on-screen
                        \ character is double-width and spans two character
                        \ blocks

 CMP #40                \ If A >= 40 then we just moved the text cursor past
 BCC wrch14             \ the right edge of the screen, so set A = 0 to wrap it
 LDA #0                 \ around to the start of the character row

.wrch14

 STA xTextCursor        \ Set the x-coordinate of the text cursor to the updated
                        \ value in A

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch15

 CMP #8                 \ If this is not a VDU 8 command, jump to wrch18 to keep
 BNE wrch18             \ checking

                        \ If we get here then we are processing a VDU 8 command
                        \
                        \ This command moves the text cursor left by one
                        \ character position, which we can do by decrementing
                        \ the x-coordinate of the text cursor (i.e. the column
                        \ number)
                        \
                        \ If the cursor was at the start of a character row then
                        \ we move it to the end of the previous row

 DEC xTextCursor        \ Decrement xTextCursor by 2
 DEC xTextCursor        \
                        \ We subtract 2 from xTextCursor because each on-screen
                        \ character is double-width and spans two character
                        \ blocks

 BPL wrch17             \ If the result is positive then we have not gone past
                        \ the left edge of the row, so jump to wrch17 to return
                        \ from the OSWRCH call

 DEC yTextCursor        \ If we get here then we have gone past the left edge of
                        \ the row, so decrement the y-coordinate of the text
                        \ cursor to move up by one row

 BPL wrch16             \ If the result is positive then we have not gone past
                        \ the top edge of the screen, so jump to wrch16 to skip
                        \ the following

 LDA #24                \ If we get here then we have gone past the top edge of
 STA yTextCursor        \ the screen, so set yTextCursor to 24 to move the
                        \ cursor to the bottom character row

.wrch16

 LDA #38                \ Set xTextCursor to 38, which is the character at the
 STA xTextCursor        \ end of the row above

.wrch17

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch18

 CMP #10                \ If this is not a VDU 10 command, jump to wrch19 to
 BNE wrch19             \ keep checking

                        \ If we get here then we are processing a VDU 10 command
                        \
                        \ This command prints a line feed, which moves the text
                        \ cursor down by one row

 JSR PrintLineFeed      \ Call PrintLineFeed to print a line feed

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch19

 CMP #13                \ If this is not a VDU 13 command, jump to wrch20 to
 BNE wrch20             \ keep checking

                        \ If we get here then we are processing a VDU 13 command
                        \
                        \ This command prints a carriage return, which moves the
                        \ text cursor to the start of the character row

 LDA #0                 \ Set xTextCursor to 0, which is the character at the
 STA xTextCursor        \ start of the current row

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch20

 CMP #' '               \ If the character we are printing is either a printable
 BCS wrch23             \ ASCII character, the delete character or a top-bit-set
                        \ character, then jump to wrch23 to process it
                        \
                        \ The space character is the first printable character
                        \ in ASCII, so this jumps when A is greater or equal to
                        \ the ASCII code for space

 CMP #4                 \ If this is not a VDU 4 command, jump to wrch21 to
 BNE wrch21             \ keep checking

                        \ If we get here then we are processing a VDU 4 command
                        \
                        \ This command causes text to be printed at the text
                        \ cursor (as opposed to the graphics cursor)

 STA printTextAtCursor  \ Set printTextAtCursor = 4 to configure printing at the
                        \ text cursor

 LDA #%00000000         \ Set textMask to eight clear bits so when we write text
 STA textMask           \ to the screen, we overwrite any existing content on
                        \ the screen

 LDA textBackground     \ We are printing text at the text cursor, so set the
 STA backgroundColour   \ background colour that we that we use when drawing the
                        \ text to the text background colour

 LDA textForeground     \ We are printing text at the text cursor, so set the
 STA foregroundColour   \ foreground colour that we that we use when drawing the
                        \ text to the text foreground colour

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch21

 CMP #5                 \ If this is not a VDU 5 command, jump to wrch22 to
 BNE wrch22             \ keep checking

                        \ If we get here then we are processing a VDU 5 command
                        \
                        \ This command causes text to be printed at the graphics
                        \ cursor (as opposed to the text cursor)

 STA printTextAtCursor  \ Set printTextAtCursor = 5 to configure printing at the
                        \ graphics cursor

 LDA #%11111111         \ Set textMask to eight set bits so when we write text
 STA textMask           \ to the screen, we merge it with any existing content
                        \ on the screen

 LDA graphicsBackground \ We are printing text at the graphics cursor, so set
 STA backgroundColour   \ the background colour that we that we use when drawing
                        \ the text to the graphics background colour

 LDA graphicsForeground \ We are printing text at the graphics cursor, so set
 STA foregroundColour   \ the foreground colour that we that we use when drawing
                        \ the text to the graphics foreground colour

.wrch22

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch23

                        \ If we get here then the character we are printing is
                        \ either a printable ASCII character, the delete
                        \ character or a top-bit-set character

 CMP #127               \ If this is not the delete character, jump to wrch24 ro
 BNE wrch24             \ keep checking

                        \ If we get here then we are printing a delete character
                        \ so we need to move the text cursor to the left and
                        \ clear the contents of that character block

 LDA #8                 \ Call HandleOSWRCH with A = 8 to perform a VDU 8
 JSR HandleOSWRCH       \ command, which moves the text cursor left by one
                        \ character position

 LDA textMask           \ Store the current value of textMask on the stack so we
 PHA                    \ can restore it after we delete the character block at
                        \ the text cursor

 LDA #%00000000         \ Set textMask to eight clear bits so when we write the
 STA textMask           \ space character to the screen, we overwrite any
                        \ existing content on the screen, thus deleting the text
                        \ under the text cursor

 LDA #' '               \ Print a space character to erase the contents of the
 JSR HandleOSWRCH       \ screen beneath the text cursor

 PLA                    \ Retrieve the value of textMask that we stored on the
 STA textMask           \ stack above

 LDA #8                 \ Printing the space will have moved the text cursor to
 JSR HandleOSWRCH       \ the right, so call HandleOSWRCH with A = 8 to perform
                        \ a second VDU 8 command, which moves the text cursor
                        \ left by one character position once again

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

.wrch24

                        \ If we get here then the character we are printing is
                        \ either a printable ASCII character or a top-bit-set
                        \ character

 CMP #128               \ If this is a printable ASCII character then jump to
 BCC wrch25             \ part 5 to print the character on-screen

                        \ If we get here then the character we are printing is
                        \ a top-bit-set character, which we don't need to
                        \ support, so we just ignore the OSWRCH calll

 JMP wrch29             \ Jump to part 6 to return from the OSWRCH call

\ ******************************************************************************
\
\       Name: HandleOSWRCH (Part 5 of 6)
\       Type: Subroutine
\   Category: Text
\    Summary: Write a printable character to the screen
\
\ ******************************************************************************

.wrch25

                        \ If we get here then we print the character in A to the
                        \ screen at the position of the text cursor, using the
                        \ character definitions in bbcMicroFont

                        \ We start by calculating the offset of the character
                        \ into the bbcMicroFont font where the character
                        \ definition lies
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

 STA characterFont      \ Set the following:
 LDA #0                 \
 ASL characterFont      \   characterFont(1 0) =   characterFont * 8
 ROL A                  \                        + bbcMicroFont(1 0) - (1 0)
 ASL characterFont
 ROL A
 ASL characterFont
 ROL A
 CLC
 ADC #HI(bbcMicroFont-1)
 STA characterFont+1

 LDA yTextCursor        \ Set the following:
 ASL A                  \
 ASL A                  \   characterRow(1 0) = (yTextCursor * 5) * 8
 CLC                    \                     = yTextCursor * 40
 ADC yTextCursor        \
 STA characterRow       \ There are 40 character in each character row, so this
 LDA #0                 \ calculates the character number at the start of the
 ASL characterRow       \ row containing the text cursor, if we count character
 ROL A                  \ numbers sequentially from the top-left of the screen
 ASL characterRow
 ROL A
 ASL characterRow
 ROL A
 STA characterRow+1

 LDA characterRow       \ Set the following:
 CLC                    \
 ADC xTextCursor        \   characterNumber(1 0) =   characterRow(1 0)
 STA characterNumber    \                          + xTextCursor
 STA osword10Block      \
 LDA characterRow+1     \ This calculates the number of the character at the
 ADC #0                 \ text cursor, if we count character numbers
 STA characterNumber+1  \ sequentially from the top-left of the screen

 ADC #&CC               \ Set the following:
 STA osword10Block+1    \
                        \   osword10Block(1 0) = characterNumber(1 0) + &CC00
                        \
                        \ For multicolour bitmap mode, the screen's colour data
                        \ is stored in screen RAM from &CC00 to &CFFF (as
                        \ configured in the SetScreenMode routine), so this sets
                        \ osword10Block(1 0) to the address of the colour data
                        \ for the character we want to print

 LDA characterNumber+1  \ Set the following:
 ASL characterNumber    \
 ROL A                  \   screenBitmap(1 0) = characterNumber(1 0) * 8 + &E000
 ASL characterNumber    \
 ROL A                  \ For multicolour bitmap mode, the screen's bitmap is
 ASL characterNumber    \ stored in the top of memory from &E000 to &FFFF (as
 ROL A                  \ configured in the SetScreenMode routine), so this sets
 CLC                    \ screenBitmap(1 0) to the address of the screen bitmap
 ADC #&E0               \ for the character we want to print
 STA screenBitmap+1
 LDA characterNumber
 STA screenBitmap

 LDY #7                 \ ???

 BIT ySignVdu25         \ If bit 7 of ySignVdu25 is clear then we are not
 BPL wrch26             \ printing the rear character of a drop shadow, so skip
                        \ the following to leave the text y-coordinate alone

                        \ If we get here then bit 7 of ySignVdu25 is set, so we
                        \ recently wrote the following VDU command to move the
                        \ graphics cursor:
                        \
                        \   VDU 25, 0, 0; -4;
                        \
                        \ So we are printing the rear character of a drop shadow
                        \ and need to move the character up the screen by one
                        \ pixel

 INC screenBitmap              \ ???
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
 LDA screenBitmap
 CLC
 ADC #8
 STA screenBitmap
 LDA screenBitmap+1
 ADC #0
 STA screenBitmap+1
 LDY #7

 BIT ySignVdu25         \ If bit 7 of ySignVdu25 is clear then we are not
 BPL wrch27             \ printing the rear character of a drop shadow, so skip
                        \ the following to leave the text y-coordinate alone

                        \ If we get here then bit 7 of ySignVdu25 is set, so we
                        \ recently wrote the following VDU command to move the
                        \ graphics cursor:
                        \
                        \   VDU 25, 0, 0; -4;
                        \
                        \ So we are printing the rear character of a drop shadow
                        \ and need to move the character up the screen by one
                        \ pixel

 DEY                    \ ???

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

\ ******************************************************************************
\
\       Name: HandleOSWRCH (Part 6 of 6)
\       Type: Subroutine
\   Category: Text
\    Summary: Return from the OSWRCH handler
\
\ ******************************************************************************

.wrch29

                        \ The BBC Micro OSWRCH call preserves the contents of
                        \ the A, X and Y registers, so we need to restore them
                        \ for code that relies on this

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
\       Name: OSWRCH variables
\       Type: Workspace
\    Address: &8CAF to &8CB5
\   Category: Text
\    Summary: Variables used to implement the BBC Micro's OSWRCH routine
\
\ ******************************************************************************

.printTextAtCursor

 EQUB 4                 \ A flag that controls whether we print text at the text
                        \ cursor or the graphics cursor
                        \
                        \   * 4 = print at text cursor (set by the VDU 4
                        \         command)
                        \
                        \   * 5 = print at graphics cursor (set by the VDU 5
                        \         command)

.textMask

 EQUB %00000000         \ A mask to apply to existing screen contents when
                        \ drawing text on-screen in OSWRCH
                        \
                        \   * Set to %00000000 when printing at the text cursor,
                        \     so the new text overwrites the screen contents
                        \
                        \   * Set to %11111111 when printing at the graphics
                        \     cursor, so the new text merges with the screen
                        \     contents

.textForeground

 EQUB %11111111         \ The text foreground colour as a four-pixel byte
                        \
                        \ Because the text foreground colour is always colour 3,
                        \ this value is hard-coded and isn't changed by a VDU
                        \ command

.textBackground

 EQUB %00000000         \ The text background colour as a four-pixel byte, which
                        \ is set by the VDU 17 command

.graphicsForeground

 EQUB %11111111         \ The graphics foreground colour as a four-pixel byte,
                        \ which is set by the VDU 18 command

.graphicsBackground

 EQUB %00000000         \ The graphics background colour as a four-pixel byte,
                        \ which is set by the VDU 18 command

.ySignVdu25

 EQUB 0                 \ Bit 7 contains the sign of the y-coordinate argument
                        \ to the most recent VDU 25 command
                        \
                        \ This is negative when printing the rear character in
                        \ a drop shadow, in which case we decrement the pixel
                        \ y-coordinate of the text to move it up the screen by
                        \ one pixel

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
 STA characterRow+1
 AND (screenBitmap),Y

 AND textMask           \ If we are printing text at the text cursor then this
                        \ line will set A to zero
                        \
                        \ If we are printing text at the graphics cursor then
                        \ line will leave A alone

 STA characterRow
 LDA characterRow+1
 AND backgroundColour
 ORA characterRow
 STA characterRow
 LDA L8CEE
 AND foregroundColour
 ORA characterRow
 STA (screenBitmap),Y
 RTS

\ ******************************************************************************
\
\       Name: OSWRCH and OSRDCH variables
\       Type: Workspace
\    Address: &8CE1 to &8CF0
\   Category: Workspaces
\    Summary: Variables used to implement the BBC Micro's OSWRCH and OSRDCH
\             routines
\
\ ******************************************************************************

.characterNumber

 EQUW 0                 \ The 16-bit character number of the character at the
                        \ text cursor in OSWRCH, if we count character numbers
                        \ sequentially from the top-left of the screen

.foregroundColour

 EQUB &FF               \ The foreground colour that we use when drawing text in
                        \ OSWRCH

.backgroundColour

 EQUB 0                 \ The background colour that we use when drawing text in
                        \ OSWRCH

.xTextCursor

 EQUB 0                 \ The number of the text column containing the text
                        \ cursor (0 to 38)

.yTextCursor

 EQUB 0                 \ The number of the text row containing the text cursor
                        \ (0 to 24)

.keyToScan

 SKIP 0                 \ The key being scanned for in the OSRDCH routine
                        \
                        \ This variable shares the same memory location as
                        \ characterRow

.characterRow

 EQUW 0                 \ The 16-bit character number at the start of the row
                        \ containing the text cursor in OSWRCH, if we count
                        \ character numbers sequentially from the top-left of
                        \ the screen
                        \
                        \ This variable shares the same memory location as
                        \ keyToScan

 EQUB &00, &00          \ These bytes appear to be unused

.characterOSWRCH

 EQUB 0                 \ The character being written in the HandleOSWRCH
                        \ routine

.xStoreOS

 EQUB 0                 \ Temporary storage for X so it can be preserved through
                        \ calls to OSWRCH and OSRDCH

.yStoreOS

 EQUB 0                 \ Temporary storage for Y so it can be preserved through
                        \ calls to OSWRCH and OSRDCH

.L8CEE

 EQUB 0                 \ ???

.lowerCaseMask

 EQUB 0                 \ A mask to apply to a key number to convert it into the
                        \ index for the lower case ASCII character in the
                        \ keyNumberToASCII table

.previousKeyPress

 EQUB 0                 \ The key number of the key that was pressed and
                        \ returned by the previous call to OSRDCH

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
 LDA (osword7Block),Y   \ contains the channel number
 TAX

 STA soundChannel       \ Store the channel number in soundChannel so we can
                        \ retrieve it later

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
 LDX soundChannel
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
 LDX soundChannel
 LDA L8EBE,X
 STA L8E96,X

.make4

 LDY #6
 LDA (osword7Block),Y
 STA L8E86,X
 RTS

\ ******************************************************************************
\
\       Name: Sound variables
\       Type: Workspace
\    Address: &8E80 to &8EBA
\   Category: Sound
\    Summary: Variables used to implement the BBC Micro's OSWORD 7 sound routine
\
\ ******************************************************************************

.L8E80

 EQUB 0                 \ ???

 EQUB &00               \ This byte appears to be unused

.L8E82

 EQUB 0                 \ ???

.soundChannel

 EQUB 0                 \ The channel of the sound being made by the current
                        \ OSWORD 7 call

.L8E84

 EQUB 0                 \ ???

.L8E85

 EQUB 0                 \ ???

.L8E86

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused


.L8E8A

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused

.L8E8E

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused

.L8E92

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused

.L8E96

 EQUB &FF, &FF, &FF     \ ???

 EQUB &FF               \ This byte appears to be unused

.L8E9A

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused

.L8E9E

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused

.L8EA2

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused

.L8EA6

 EQUB 0, 0, 0           \ ???

 EQUB &00               \ This byte appears to be unused

.L8EAA

 EQUB 0, 0, 0, 0, 0, 0  \ ???
 EQUB 0, 0, 0, 0, 0, 0
 EQUB 0, 0, 0, 0, 0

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
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   A                   ???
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
INCLUDE "library/c64/main/variable/keynumbertoascii.asm"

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
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ unused and contain workspace
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ noise left over from the
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ assembly process
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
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

 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ These bytes appear to be
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ unused and contain workspace
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ noise left over from the
 EQUB &FF, &00, &00, &FF, &FF, &00, &00, &FF    \ assembly process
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
INCLUDE "library/c64/main/variable/sightsdeltalo.asm"
INCLUDE "library/c64/main/variable/sightsdeltahi.asm"
INCLUDE "library/c64/main/subroutine/updatescreenoffset.asm"
INCLUDE "library/common/main/subroutine/showscreenbuffer.asm"
INCLUDE "library/c64/main/subroutine/showbuffercolumn.asm"
INCLUDE "library/c64/main/subroutine/showbufferrow.asm"
INCLUDE "library/c64/main/variable/duplicateoffset.asm"
INCLUDE "library/c64/main/subroutine/copyto2characters.asm"
INCLUDE "library/c64/main/subroutine/copytocharacters.asm"
INCLUDE "library/c64/main/subroutine/copytocharacter.asm"
INCLUDE "library/c64/main/subroutine/shownewlandscape.asm"
INCLUDE "library/c64/main/variable/characterdelta.asm"
INCLUDE "library/c64/main/variable/screendelta.asm"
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
 EQUB &80, &20, &08, &02, &00, &00, &00, &FB    \ unused and contain workspace
 EQUB &02, &02, &02, &02, &02, &FB, &00, &00    \ noise left over from the
 EQUB &00, &02, &02, &01, &00, &00, &00, &00    \ assembly process
 EQUB &00, &01, &02, &02, &80

INCLUDE "library/c64/main/subroutine/removesights.asm"
INCLUDE "library/common/main/variable/sightsmoveaddrlo.asm"
INCLUDE "library/common/main/variable/sightsmoveaddrhi.asm"
INCLUDE "library/c64/main/subroutine/setscreenmode.asm"
INCLUDE "library/c64/main/subroutine/resetgamescreen.asm"
INCLUDE "library/c64/main/subroutine/setcolourram.asm"
INCLUDE "library/c64/main/variable/screenmode.asm"

 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ These bytes appear to be
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ unused and contain workspace
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ noise left over from the
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00    \ assembly process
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
 EQUB &00, &FF, &FF, &00, &00, &FF, &FF, &00
 EQUB &00, &FF, &FF, &00, &40, &FF, &FF

 EQUB &B3, &90, &B2, &00, &13, &53, &74, &72    \ These bytes appear to be
 EQUB &69, &6E, &67, &20, &74, &6F, &6F, &20    \ unused and contain workspace
 EQUB &6C, &6F, &6E, &67, &00, &20, &B2, &BD    \ noise left over from the
 EQUB &20, &20, &9E, &A8, &D0, &6A, &18, &86    \ assembly process
 EQUB &37, &A0, &00, &B1, &04, &65, &36, &B0    \
 EQUB &DA, &AA, &48, &A4, &36, &B9, &FF, &05    \ They actually contain part of
 EQUB &9D, &FF, &05, &CA, &88, &D0, &F6, &20    \ the BBC Micro BASIC II ROM,
 EQUB &CB, &BD, &68, &85, &36, &A6, &37, &98    \ from address &9C00 to &9C9F
 EQUB &F0, &03, &20, &D1, &9D, &E0, &2B, &F0
 EQUB &05, &E0, &2D, &F0, &68, &60, &A8, &F0
 EQUB &C4, &30, &38, &20, &CE, &9D, &A8, &F0
 EQUB &2F, &30, &4C, &A0, &00, &18, &B1, &04
 EQUB &65, &2A, &85, &2A, &C8, &B1, &04, &65
 EQUB &2B, &85, &2B, &C8, &B1, &04, &65, &2C
 EQUB &85, &2C, &C8, &B1, &04, &65, &2D, &85
 EQUB &2D, &18, &A5, &04, &69, &04, &85, &04
 EQUB &A9, &40, &90, &C1, &E6, &05, &B0, &BD
 EQUB &4C, &0E, &8C, &20, &51, &BD, &20, &D1
 EQUB &9D, &A8, &F0, &F4, &86, &27, &30, &03
 EQUB &20, &BE, &A2, &20, &7E, &BD, &20, &00

INCLUDE "library/common/main/variable/objpointrange.asm"
INCLUDE "library/common/main/variable/objpolygonrange.asm"
INCLUDE "library/common/main/variable/objpolygonphases.asm"

 EQUB &00               \ This byte appears to be unused

INCLUDE "library/common/main/variable/sightsbyteaddrlo.asm"
INCLUDE "library/common/main/variable/objmeanie.asm"
INCLUDE "library/common/main/variable/enemyyawstep.asm"

 EQUB &30, &DF, &A5, &2D, &C5, &2C, &D0, &D6    \ These bytes appear to be
 EQUB &A8, &F0, &04, &C9, &FF, &D0, &CF, &45    \ unused and contain workspace
 EQUB &2B, &30, &CB, &20, &1D, &9E, &86, &27    \ noise left over from the
 EQUB &A8, &F0, &DF, &30, &B5, &A5, &2D, &C5    \ assembly process
 EQUB &2C, &D0, &AC, &A8, &F0, &04, &C9, &FF    \
 EQUB &D0, &A5, &45, &2B, &30, &A1, &A5, &2D    \ They actually contain part of
 EQUB &48, &20, &71, &AD, &A2, &39, &20, &44    \ the BBC Micro BASIC II ROM,
 EQUB &BE, &20, &EA, &BD, &68, &45, &2D, &85    \ from address &9D3F to &9DDF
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
 EQUB &20, &81, &A3, &20, &99, &A6, &D0, &DC    \ unused and contain workspace
 EQUB &98, &10, &03, &20, &E4, &A3, &A2, &00    \ noise left over from the
 EQUB &A0, &00, &B9, &2A, &00, &48, &29, &0F    \ assembly process
 EQUB &95, &3F, &68, &4A, &4A, &4A, &4A, &E8    \
 EQUB &95, &3F, &E8, &C8, &C0, &04, &D0, &EA    \ They actually contain part of
 EQUB &CA, &F0, &04, &B5, &3F, &F0, &F9, &B5    \ the BBC Micro BASIC II ROM,
 EQUB &3F, &C9, &0A, &90, &02, &69, &06, &69    \ from address &9E80 to &9F1F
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
 EQUB &06, &A9, &01, &C0, &FF, &D0, &17, &A9    \ unused and contain workspace
 EQUB &30, &20, &66, &A0, &A9, &2E, &20, &66    \ noise left over from the
 EQUB &A0, &A9, &30, &E6, &49, &F0, &05, &20    \ assembly process
 EQUB &66, &A0, &D0, &F7, &A9, &80, &85, &4E    \
 EQUB &20, &40, &A0, &C6, &4E, &D0, &05, &A9    \ They actually contain part of
 EQUB &2E, &20, &66, &A0, &C6, &38, &D0, &F0    \ the BBC Micro BASIC II ROM,
 EQUB &A4, &37, &88, &F0, &18, &88, &F0, &11    \ from address &9FC0 to &A05F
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
 EQUB &20, &F4, &A1, &C6, &49, &D0, &F9, &F0    \ unused and contain workspace
 EQUB &07, &20, &4D, &A2, &E6, &49, &D0, &F9    \ noise left over from the
 EQUB &20, &5C, &A6, &38, &A9, &FF, &60, &A5    \ assembly process
 EQUB &32, &85, &2D, &29, &80, &05, &31, &D0    \
 EQUB &CC, &A5, &35, &85, &2A, &A5, &34, &85    \ They actually contain part of
 EQUB &2B, &A5, &33, &85, &2C, &A9, &40, &38    \ the BBC Micro BASIC II ROM,
 EQUB &60, &20, &4B, &A1, &49, &FF, &38, &60    \ from address &A100 to &A19F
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
 EQUB &66, &41, &66, &42, &60, &38, &A5, &30    \ unused and contain workspace
 EQUB &E9, &04, &85, &30, &B0, &02, &C6, &2F    \ noise left over from the
 EQUB &20, &3F, &A2, &20, &08, &A2, &20, &3F    \ assembly process
 EQUB &A2, &20, &42, &A2, &20, &42, &A2, &20    \
 EQUB &42, &A2, &20, &08, &A2, &A9, &00, &85    \ They actually contain part of
 EQUB &3E, &A5, &31, &85, &3F, &A5, &32, &85    \ the BBC Micro BASIC II ROM,
 EQUB &40, &A5, &33, &85, &41, &A5, &34, &85    \ from address &A240 to &A2DF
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
 EQUB &4B, &A9, &04, &85, &4C, &A0, &00, &A5    \ unused and contain workspace
 EQUB &30, &91, &4B, &C8, &A5, &2E, &29, &80    \ noise left over from the
 EQUB &85, &2E, &A5, &31, &29, &7F, &05, &2E    \ assembly process
 EQUB &91, &4B, &A5, &32, &C8, &91, &4B, &A5    \
 EQUB &33, &C8, &91, &4B, &A5, &34, &C8, &91    \ They actually contain part of
 EQUB &4B, &60, &20, &F5, &A7, &A0, &04, &B1    \ the BBC Micro BASIC II ROM,
 EQUB &4B, &85, &34, &88, &B1, &4B, &85, &33    \ from address &A380 to &A41F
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
 EQUB &6C, &A4, &20, &B6, &A4, &4C, &6C, &A4    \ unused and contain workspace
 EQUB &20, &FD, &A4, &4C, &7E, &AD, &20, &4E    \ noise left over from the
 EQUB &A3, &20, &8D, &A3, &A5, &3B, &85, &2E    \ assembly process
 EQUB &A5, &3C, &85, &2F, &A5, &3D, &85, &30    \
 EQUB &A5, &3E, &85, &31, &A5, &3F, &85, &32    \ They actually contain part of
 EQUB &A5, &40, &85, &33, &A5, &41, &85, &34    \ the BBC Micro BASIC II ROM,
 EQUB &A5, &42, &85, &35, &60, &20, &7E, &AD    \ from address &A4C0 to &A55F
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
 EQUB &60, &7F, &5E, &5B, &D8, &AA, &80, &31    \ unused and contain workspace
 EQUB &72, &17, &F8, &06, &7A, &12, &38, &A5    \ noise left over from the
 EQUB &0B, &88, &79, &0E, &9F, &F3, &7C, &2A    \ assembly process
 EQUB &AC, &3F, &B5, &86, &34, &01, &A2, &7A    \
 EQUB &7F, &63, &8E, &37, &EC, &82, &3F, &FF    \ They actually contain part of
 EQUB &FF, &C1, &7F, &FF, &FF, &FF, &FF, &85    \ the BBC Micro BASIC II ROM,
 EQUB &4D, &84, &4E, &20, &85, &A3, &A0, &00    \ from address &A860 to &AA43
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
\    Summary: OSWORD blocks for making the various game sounds
\
\ ------------------------------------------------------------------------------
\
\ Byte #0: Channel (0 to 2)
\
\ Byte #1: ???
\
\ Byte #2: ???
\
\ Byte #3: ???
\
\ Byte #4: Pitch
\
\ Byte #5: ???
\
\ Byte #6: ???
\
\ Byte #7: ???
\
\ ******************************************************************************

.soundData

 EQUB &00, &81, &94, &00, &30, &A8, &0C, &80    \ Sound data block #0: 0 to 7

 EQUB &00, &41, &94, &00, &1E, &A1, &0C, &80    \ Sound data block #1: 8 to 15

 EQUB &00, &81, &DF, &E0, &64, &08, &FF, &80    \ Sound data block #2: 16 to 23

 EQUB &01, &21, &0B, &2B, &22, &08, &3E, &00    \ Sound data block #3: 24 to 31

 EQUB &01, &21, &DA, &8B, &22, &08, &14, &07    \ Sound data block #4: 32 to 39

 EQUB &02, &41, &08, &00, &90, &08, &14, &0E    \ Sound data block #5: 40 to 47

 EQUB &00, &81, &02, &00, &9A, &98, &01, &80    \ Sound data block #6: 48 to 55

 EQUB &99, &00, &06, &A5, &19, &48, &A5, &1A    \ Sound data block #7: 56 to 63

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
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ unused and contain workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise left over from the
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ assembly process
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

INCLUDE "library/common/main/variable/maxaltitude.asm"

 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ These bytes appear to be
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ unused and contain workspace
                                                \ noise left over from the
                                                \ assembly process

INCLUDE "library/common/main/variable/xtilemaxaltitude.asm"
INCLUDE "library/common/main/variable/ztilemaxaltitude.asm"

 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ These bytes appear to be
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ unused and contain workspace
 EQUB &FF, &FF, &00, &00, &FF, &FF, &00, &00    \ noise left over from the
 EQUB &FF, &FF, &00, &00, &FF, &BF, &00, &00    \ assembly process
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
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF

INCLUDE "library/c64/main/variable/branchoffset.asm"
INCLUDE "library/c64/main/variable/startoffset.asm"
INCLUDE "library/c64/main/variable/ystoreupcharacter.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_1_of_8.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_2_of_8.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_3_of_8.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_4_of_8.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_5_of_8.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_6_of_8.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_7_of_8.asm"
INCLUDE "library/c64/main/subroutine/scrollcharacters_part_8_of_8.asm"

 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ These bytes appear to be
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ unused and contain workspace
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ noise left over from the
 EQUB &00, &00, &FF, &FF, &00, &00, &FF, &FF    \ assembly process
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
 EQUB &00, &40, &FF, &FF

\ ******************************************************************************
\
\ Save gma3.bin
\
\ ******************************************************************************

 SAVE "versions/c64/3-assembled-output/gma4.bin", CODE_2%-2, P%, LOAD_2%
