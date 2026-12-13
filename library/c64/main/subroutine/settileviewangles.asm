\ ******************************************************************************
\
\       Name: SetTileViewAngles
\       Type: Subroutine
\   Category: Drawing the landscape
\    Summary: Calculate the tile angles using the cache from CacheTileAngles and
\             the algorithm from parts 2 to 4 of GetTileViewAngles
\
\ ------------------------------------------------------------------------------
\
\ This routine returns the same data as the GetTileViewAngles routine, but it
\ uses the cache of pitch and yaw angles from the CacheTileAngles routine to
\ speed up the calculation.
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   Y                   The tile column of the tile we are analysing, from the
\                       perspective of the viewer
\
\   zTile               The tile row of the tile we are analysing, from the
\                       perspective of the viewer
\
\   drawingTableOffset  Defines where we store the results of the analysis in
\                       the tileViewData, drawViewYaw and drawViewPitch drawing
\                       data tables; each table contains two complete sets of
\                       tile data, with the first table at offset 0 and the
\                       second table at offset 32, so we store the results
\                       as follows:
\
\                         * 0 = store the results in the first table
\                               e.g. in the 32-byte table at tileViewData
\
\                         * 32 = store the results in the second table
\                               e.g. in the 32-byte table at tileViewData+32
\
\ ------------------------------------------------------------------------------
\
\ Returns:
\
\   tileViewData        Tile data for this tile corner, stored in the relevant
\                       entry for this tile corner
\
\   drawViewYaw(Hi Lo)  The yaw angle, stored in the relevant entry for this
\                       tile corner
\
\   drawViewPitchHi     High byte of the pitch angle, stored in the relevant
\                       entry for this tile corner
\
\   drawViewPitchLo     Low byte of the pitch angle, stored in the relevant
\                       entry for this tile corner
\
\   tileIsOnScreen      Determines whether the tile corner is on-screen (i.e.
\                       within the max and min yaw angle limits):
\
\                         * %00000000 = tile is not on-screen and is past the
\                                       left edge of the screen
\
\                         * %10000000 = tile is on-screen
\
\                         * %10000001 = tile is not on-screen and is past the
\                                       right edge of the screen
\
\   A                   The value of tileIsOnScreen is also returned in A
\
\   Z flag              The Z flag is set according to the value of
\                       tileIsOnScreen, so a BNE or BEQ following the call to
\                       GetTileViewAngles will act accordingly
\
\   C flag              The C flag is clear to indicate that we have not gone
\                       past the end of the tile row, which is used when calling
\                       this routine via GetTileEdgeToLeft or GetTileEdgeToRight
\
\   Y                   Y is preserved
\
\ ******************************************************************************

.SetTileViewAngles

 STY xTile              \ Store the tile column in xTile, so we can analyse the
                        \ tile at (xTile, zTile)

 STY yStoreTileView     \ Store Y in yStoreTileView so it can be preserved
                        \ across calls to the routine

 TYA                    \ Set drawingTableIndex = Y + drawingTableOffset
 ORA drawingTableOffset \
 STA drawingTableIndex  \ So drawingTableIndex is the index into the drawing
                        \ tables for the tile we are analysing

                        \ We start by fetching the tile data for the tile corner
                        \ we are analysing, and for that we need to know the
                        \ tile coordinates in terms of the 3D world, as that's
                        \ how the tileData table is organised
                        \
                        \ The following code sets (A, Y) to the coordinate of
                        \ the tile corner we are analysing, i.e. (xTile, zTile),
                        \ but with the axes rotated to match the orientation of
                        \ the 3D world rather than the viewer (as xTile and
                        \ zTile contain the coordinates from the perspective of
                        \ the viewer, not the 3D world)
                        \
                        \ This is the reverse of the process described in part 1
                        \ of the DrawLandscapeView routine, which changes the
                        \ frame of reference from the 3D world to the viewer
                        \
                        \ In that routine, we map the following coordinate
                        \ changes, depending on the direction in which the
                        \ viewer is facing compared to the 3D world's default
                        \ axes:
                        \
                        \    * If the viewer has not turned:
                        \      (x, z) maps to (x, z)
                        \
                        \    * If the viewer has turned right:
                        \      (x, z) maps to (30 - z, x)
                        \
                        \    * If the viewer has turned around:
                        \      (x, z) maps to (30 - x, 30 - z)
                        \
                        \    * If the viewer has turned left:
                        \      (x, z) maps to (z, 30 - x)
                        \
                        \ So we apply the same logic here, but in the reverse
                        \ direction, as we want to move from the viewer's frame
                        \ of reference into the 3D world's frame of reference
                        \
                        \ Note that the logic in DrawLandscapeView subtracts
                        \ from 30, while here we subtract from 31, because this
                        \ logic is working with tile corners, while the logic in
                        \ DrawLandscapeView is working with tiles

 BIT viewingArcRightYaw \ If bit 7 of the quadrant containing the right edge of
 BMI vang2              \ the viewing arc is set, jump to vang2

 BVS vang1              \ If bit 6 of the quadrant containing the right edge of
                        \ the viewing arc is set, jump to vang1

                        \ If we get here then:
                        \
                        \   * Bit 7 of the right edge's quadrant is clear
                        \   * Bit 6 of the right edge's quadrant is clear
                        \
                        \ This means that the right edge of the viewing arc is
                        \ in the 12 o'clock to 3 o'clock quadrant
                        \
                        \ This means that the viewer has not turned, so we can
                        \ use the tile coordinates unchanged

 LDA xTile              \ Set A = xTile

 LDY zTile              \ Set Y = zTile

 JMP vang4              \ Jump to vang4 to keep going

.vang1

                        \ If we get here then:
                        \
                        \   * Bit 7 of the right edge's quadrant is clear
                        \   * Bit 6 of the right edge's quadrant is set
                        \
                        \ This means that the right edge of the viewing arc is
                        \ in the 3 o'clock to 6 o'clock quadrant
                        \
                        \ This means that the viewer has turned right, so we can
                        \ turn left to go back to the 3D world
                        \
                        \ Turning left maps (x, z) maps to (z, 31 - x), so
                        \ that's what we do now

 LDA #31                \ Set Y = 31 - xTile
 SEC
 SBC xTile
 TAY

 LDA zTile              \ Set A = zTile

 JMP vang4              \ Jump to vang4 to keep going

.vang2

                        \ If we get here then bit 7 of the quadrant containing
                        \ the right edge of the viewing arc is set

 BVS vang3              \ If bit 6 of the quadrant containing the right edge of
                        \ the viewing arc is set, jump to vang3

                        \ If we get here then:
                        \
                        \   * Bit 7 of the right edge's quadrant is set
                        \   * Bit 6 of the right edge's quadrant is clear
                        \
                        \ This means that the viewer has turned around, so we
                        \ turn back around to go back to the 3D world
                        \
                        \ Turning around maps (x, z) maps to (31 - x, 31 - z),
                        \ so that's what we do now

 LDA #31                \ Set Y = 31 - zTile
 SEC
 SBC zTile
 TAY

 LDA #31                \ Set A = 31 - xTile
 SEC
 SBC xTile

 JMP vang4              \ Jump to vang4 to keep going

.vang3

                        \ If we get here then:
                        \
                        \   * Bit 7 of the right edge's quadrant is set
                        \   * Bit 6 of the right edge's quadrant is set
                        \
                        \ This means that the right edge of the viewing arc is
                        \ in the 9 o'clock to 12 o'clock quadrant
                        \
                        \ This means that the viewer has turned left, so we can
                        \ turn right to go back to the 3D world
                        \
                        \ Turning right maps (x, z) maps to (31 - z, x), so
                        \ that's what we do now

 LDA #31                \ Set A = 31 - zTile
 SEC
 SBC zTile

 LDY xTile              \ Set Y = xTile

.vang4

                        \ We now have the tile coordinates for the tile that we
                        \ are analysing, but in 3D world coordinates, so we can
                        \ now fetch the tile data
                        \
                        \ The 3D world coordinates for the tile are in (A, Y),
                        \ so we can fetch the tile data using code that's very
                        \ similar to the GetTileData routine
                        \
                        \ In the following comments I will refer to (A, Y) as
                        \ (xTile, zTile), just as in GetTileData, as that's a
                        \ bit easier to follow than A and Y

 STY T                  \ Store zTile in T, so we can use it in the following
                        \ calculation

 TAX                    \ Set Y = (xTile << 3 and %11100000) + zTile
 ASL A                  \       = (xTile >> 2 and %00000111) << 5 + zTile
 ASL A                  \       = (xTile div 4) * &20 + zTile
 ASL A
 AND #%11100000
 ORA T
 TAY

 TXA                    \ Set A = bits 0-1 of xTile
 AND #%00000011         \       = xTile mod 4

 STA T                  \ Store A in T so we can use it in part 3 to calculate
                        \ the address of the tile's visibility bit

                        \ The low byte of tileDataPage(1 0) gets set to zero in
                        \ ResetVariables and is never changed
                        \
                        \ The low byte of tileData is also zero, as we know that
                        \ tileData is &0400
                        \
                        \ So in the following, we are just adding the high bytes
                        \ to get a result that is on a page boundary

 CLC                    \ Set the following:
 ADC #HI(tileData)      \
 STA tileDataPage+1     \   tileDataPage(1 0) = tileData + (A 0)
                        \                     = tileData + (xTile mod 4) * &100

                        \ So we now have the following:
                        \
                        \   tileDataPage(1 0) = tileData + (xTile mod 4) * &100
                        \
                        \   Y = (xTile div 4) * &20 + zTile
                        \
                        \ The address in tileDataPage(1 0) is the page within
                        \ tileData for the tile anchored at (xTile, zTile), and
                        \ is always one of &0400, &0500, &0600 or &0700 because
                        \ (xTile mod 4) is one of 0, 1, 2 or 3
                        \
                        \ The value of Y is the offset within that page of the
                        \ tile data for the tile anchored at (xTile, zTile)
                        \
                        \ We can therefore fetch the tile data for the specified
                        \ tile using Y as an index offset from tileDataPage(1 0)
                        \
                        \ We can use the same offset for the cache tables that
                        \ we are filling, so next we calculate the addresses of
                        \ those tables
                        \
                        \ There are four cache tables:
                        \
                        \   * angle1Hi and angle1Lo, which cache angle1(Hi Lo)
                        \     between them
                        \
                        \   * angle2Hi and angle2Lo, which cache angle2(Hi Lo)
                        \     between them
                        \
                        \ We now set up variables that point to the addresses of
                        \ these tables, in the following variables:
                        \
                        \   * angle1LoAddr(1 0)
                        \
                        \   * angle1HiAddr(1 0)
                        \
                        \   * angle2LoAddr(1 0)
                        \
                        \   * angle2HiAddr(1 0)
                        \
                        \ The low bytes of all these addresses are all set to
                        \ zero by the ResetVariables routine and don't change,
                        \ so we just need to set the high addresses (this works
                        \ because the cache tables are all aligned with page
                        \ boundaries from &BC00 onwards)

 ADC #HI(angle1Lo-tileData)     \ Set the following variables:
 STA angle1LoAddr+1             \
 ADC #HI(angle1Hi-angle1Lo)     \   * angle1LoAddr+1 = address of angle1Lo table
 STA angle1HiAddr+1             \
 ADC #HI(angle2Lo-angle1Hi)     \   * angle1HiAddr+1 = address of angle1Hi table
 STA angle2LoAddr+1             \
 ADC #HI(angle2Hi-angle2Lo)     \   * angle2LoAddr+1 = address of angle2Lo table
 STA angle2HiAddr+1             \
                                \   * angle2LoAddr+1 = address of angle2Hi table

                        \ We now calculate the yaw angle for the tile corner by
                        \ fetching the angle from the cache at angle1(Hi Lo) and
                        \ subtracting the following:
                        \
                        \   * gameLeftYawHi from the high byte so the result
                        \     is the relative yaw angle from the left edge of
                        \     the screen during gameplay, so the result is
                        \     effectively a screen x-coordinate where zero is
                        \     the left screen edge
                        \
                        \   * yawAdjustmentLo from the low byte so if we are
                        \     drawing an object for updating, we include the
                        \     correct yaw offset to enable the object to be
                        \     drawn flush with the left edge of the screen
                        \     buffer (see the DrawUpdatedObject routine)

 LDX drawingTableIndex  \ Set X to the drawing table index for this tile

 LDA (angle1LoAddr),Y   \ Set drawViewYaw(Hi Lo) for this tile to:
 SEC                    \
 SBC yawAdjustmentLo    \   angle1(Hi Lo) - (gameLeftYawHi 0)
 STA drawViewYawLo,X    \                 - (0 yawAdjustmentLo)
                        \
                        \ starting with the low bytes

 LDA (angle1HiAddr),Y   \ And then the high bytes
 SBC gameLeftYawHi
 STA drawViewYawHi,X

                        \ We calculate the pitch angle for the tile corner by
                        \ fetching the angle from the cache at angle2(Hi Lo) and
                        \ subtracting pitchAdjustment(1 0) ???

 LDA (angle2LoAddr),Y   \ Set drawViewPitch(Hi Lo) for this tile to:
 SEC                    \
 SBC pitchAdjustment    \   angle2(Hi Lo) - pitchAdjustment(1 0)
 STA drawViewPitchLo,X

 LDA (angle2HiAddr),Y   \ And then the high bytes
 SBC pitchAdjustment+1
 STA drawViewPitchHi,X

 LDA (tileDataPage),Y   \ Set A to the tile data for the tile anchored at
                        \ (xTile, zTile)

 STA tileViewData,X     \ Store the tile data in the correct place in the
                        \ tileViewData table

 CMP #%11000000         \ If both bits 6 and 7 are set in the tile data then the
 BCS vang5              \ tile we are analysing contains an object, in which
                        \ case jump to tang8 to skip the following

                        \ If we get here then there is no object on the tile

                        \ We now fetch the tile's visibility bit from the
                        \ tileVisibility table, using the reverse of the logic
                        \ in the GetTileVisibility routine for calculating the
                        \ address of the visibility bit

 TYA                    \ Shift Y right by one place, so the C flag is set to
 LSR A                  \ bit 0 of zTile (the row number), and Y contains the
 TAY                    \ following:
                        \
                        \   * Bits 4 to 6 contain bits 2 to 4 of xTile (the
                        \     column number)
                        \
                        \   * Bits 0 to 3 contain bits 1 to 4 of zTile (the
                        \     row number)
                        \
                        \ This therefore gives us the offset in the visibility
                        \ table for the tile's visibility byte, as per the
                        \ GetTileVisibility routine

 ROL T                  \ In part 2 we set T to bits 0-1 of xTile (the column
                        \ number), so this sets T as follows:
                        \
                        \    * Bit 0 contains bit 0 of the of the tile row in
                        \      zTile (via the C flag from above)
                        \
                        \    * Bits 1-2 contain bits 0-1 of the column number in
                        \      xTile
                        \
                        \ This therefore gives us the bit number within the byte
                        \ in the visibility table for the tile's visibility, as
                        \ per the GetTileVisibility routine

 LDA tileVisibility,Y   \ Set A to the visibility byte that contains the
                        \ visibility bit for this tile

 LDY T                  \ Fetch the Y-th bit from the visibility byte, which
 AND visibileBitMask,Y  \ contains the specific visibility bit for this tile


 BNE vang5              \ If the visibility bit is set then A will be non-zero,
                        \ so skip the following instruction, leaving the entry
                        \ for this tile to contain the non-zero tile data that
                        \ we stored in tileViewData,X at the end of part 2 ???

 STA tileViewData,X     \ The visibility bit is zero, so zero the entry in the
                        \ tileViewData table for this tile (which otherwise
                        \ would contain the tile data that we set in part 2)

.vang5

                        \ We now need to work out the value of tileIsOnScreen
                        \ to return
                        \
                        \ We set tileIsOnScreen to zero at the start of the
                        \ routine, to indicate that the tile is not on-screen
                        \
                        \ We now set the following bits if applicable:
                        \
                        \   * Set bit 7 when
                        \              drawViewYaw(Hi Lo) >= bufferMinYaw(Hi Lo)
                        \
                        \   * Set bit 0 when drawViewYawHi >= bufferMaxYawHi
                        \
                        \ So bit 7 is set when the tile corner is inside the
                        \ minimum yaw limit, and bit 0 is set when the tile
                        \ corner is inside (but not on) the maximum yaw limit
                        \
                        \ If the yaw limit is the screen size, then the two bits
                        \ determine whether the tile is on-screen ???

 LDA #0                 \ Set A = 0 so we can use it to build the value of
                        \ tileIsOnScreen to return from the subroutine

 LDY drawViewYawHi,X    \ If drawViewYawHi < bufferMinYawHi, jump to vang7 to
 CPY bufferMinYawHi     \ return with tileIsOnScreen = 0, as the tile is off the
 BCC vang7              \ left of the screen edge


 BNE vang6              \ If drawViewYawHi > bufferMinYawHi, jump to vang6 with
                        \ the C flag set to set bit 7 of tileIsOnScreen

                        \ If we get here then drawViewYawHi = bufferMinYawHi, so
                        \ we now check the low bytes

 LDY drawViewYawLo,X    \ If drawViewYawLo < bufferMinYawLo, jump to vang7 to
 CPY bufferMinYawLo     \ return with tileIsOnScreen = 0
 BCC vang7

 LDY drawViewYawHi,X    \ If we get here then drawViewYawLo >= bufferMinYawLo,
                        \ so the C flag is set, and we set Y to drawViewYawHi
                        \ for the comparison below

.vang6

                        \ If we get here then the C flag is set, as we have to
                        \ pass through a BCC to get here

 ROR A                  \ Set bit 7 of A, so bit 7 is set if the tile is on or
                        \ to the right of the minimum yaw limit, i.e. to the
                        \ right of the left edge of the screen

 CPY bufferMaxYawHi     \ If drawViewYawHi < bufferMaxYawHi, jump to vang7 to
 BCC vang7              \ return from the routine with bit 0 of tileIsOnScreen
                        \ clear

                        \ If we get here then drawViewYawHi >= bufferMaxYawHi,
                        \ so the tile is off-screen to the right

 ADC #0                 \ Set bit 0 of tileIsOnScreen to indicate that the tile
                        \ is to the right of the maximum yaw limit, i.e. to the
                        \ right of the right edge of the screen (this addition
                        \ adds 1 to A, thus setting bit 1, because we know the
                        \ C flag is set)

.vang7

 LDY yStoreTileView     \ Restore Y so that it's preserved

 STA tileIsOnScreen     \ Store the value of A in tileIsOnScreen

 TAX                    \ Copy the value of A into X to set the flags so we can
                        \ return them from the subroutine

 CLC                    \ Clear the C flag to indicate that we have not gone
                        \ past the end of the tile row, which is used when
                        \ calling this routine via GetTileEdgeToLeft or
                        \ GetTileEdgeToRight

 RTS                    \ Return from the subroutine

