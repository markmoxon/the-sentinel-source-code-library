\ ******************************************************************************
\
\       Name: GetTileViewAngles (Part 1 of 4)
\       Type: Subroutine
\   Category: Drawing the landscape
\    Summary: Calculate the pitch and yaw angles for a tile corner, relative to
\             a viewer object (e.g. the player), and whether it is on-screen
\  Deep dive: Converting coordinates to angles
\             Calculating quadrants for the landscape view
\             Drawing the landscape view
\             Drawing 3D text using blocks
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

.GetTileViewAngles

IF _C64_VERSION

 BIT screenMode         \ If bit 7 of screenMode is clear then the screen is in
 BPL tang1              \ multicolour bitmap mode and this is not the main game
                        \ screen, so skip the following to calculate the tile
                        \ angles without using the cache

                        \ This is the main game screen, so we can use the cache
                        \ of tile pitch and yaw angles to speed up the
                        \ calculation of the tile angles

 JMP SetTileViewAngles  \ Calculate the tile's visibility using the cache of
                        \ tile pitch and yaw angles, which was populated by the
                        \ CacheTileAngles routine, and return the same set of
                        \ data as GetTileViewAngles, returning from the
                        \ subroutine using a tail call

.tang1

ENDIF

 STY xTile              \ Store the tile column in xTile, so we can analyse the
                        \ tile at (xTile, zTile)

 STY yStoreTileView     \ Store Y in yStoreTileView so it can be preserved
                        \ across calls to the routine

 TYA                    \ Set drawingTableIndex = Y + drawingTableOffset
 ORA drawingTableOffset \
 STA drawingTableIndex  \ So drawingTableIndex is the index into the drawing
                        \ tables for the tile we are analysing

 LDA #0                 \ Set tileIsOnScreen = 0, so the default is that the
 STA tileIsOnScreen     \ tile is not on-screen (we change this in part 3 if it
                        \ is on-screen)

 LDX viewingObject      \ Set X to the number of the object that is viewing the
                        \ landscape

                        \ We start by calculating the difference (the delta) in
                        \ the x-axis between the viewer and the tile we are
                        \ analysing

 LDA #128               \ Set the low byte of xDelta(Hi Lo) to 128
 STA xDeltaLo

 CLC                    \ Set the high byte of xDelta(Hi Lo) to the following:
 LDA xTile              \
 SBC xTileViewer        \   xTile - xTileViewer - 1 - xTitleOffset
 SEC                    \
 SBC xTitleOffset       \ Note that xTitleOffset is zero during gameplay, and is
 STA xDeltaHi           \ only non-zero when we are drawing large 3D text on the
                        \ title screen, so let's ignore it for now to keep
                        \ things simple
                        \
                        \ Setting the low byte of xDelta to 128 effectively adds
                        \ 0.5 to the result, so we get this:
                        \
                        \   xDelta(Hi Lo) = xTile - xTileViewer - 0.5
                        \
                        \ So this is the delta along the x-axis between the
                        \ viewer and the tile that we are analysing

 BPL tang2              \ If the result is positive then jump to tang2 to skip
                        \ the following

 LDA #0                 \ Negate the result to make it positive, so we now have:
 SEC                    \
 SBC xDeltaLo           \   (A xDeltaLo) = |xTile - xTileViewer - 0.5|
 STA xDeltaLo
 LDA #0
 SBC xDeltaHi

.tang2

 STA xDeltaAbsoluteHi   \ Set xDeltaAbsoluteHi = |xDeltaHi|
                        \
                        \ So we now have the absolute z-axis length in:
                        \
                        \   (xDeltaAbsoluteHi xDeltaLo)
                        \
                        \ and the original high byte of the signed x-axis length
                        \ is still in xDeltaHi

                        \ We now do the same thing but for the z-axis, so that
                        \ zDelta contains the difference (the delta) in the
                        \ z-axis between the viewer and the tile we are
                        \ analysing

 LDA #128               \ Set the low byte of zDelta(Hi Lo) to 128
 STA zDeltaLo

 CLC                    \ Set the high byte of zDelta(Hi Lo) to the following:
 LDA zTile              \
 SBC zTileViewer        \   zTile - zTileViewer - 1
 STA zDeltaHi           \
                        \ Setting the low byte of zDelta to 128 effectively adds
                        \ 0.5 to the result, so we get this:
                        \
                        \   zDelta(Hi Lo) = zTile - zTileViewer - 0.5
                        \
                        \ So this is the delta along the z-axis between the
                        \ viewer and the tile that we are analysing

 BPL tang3              \ If the result is positive then jump to tang3 to skip
                        \ the following

 LDA #0                 \ Negate the result to make it positive, so we now have:
 SEC                    \
 SBC zDeltaLo           \   (A zDeltaLo) = |zTile - zTileViewer - 0.5|
 STA zDeltaLo
 LDA #0
 SBC zDeltaHi

.tang3

 STA zDeltaAbsoluteHi   \ Set zDeltaAbsoluteHi = |zDeltaHi|
                        \
                        \ So we now have the absolute z-axis length in:
                        \
                        \   (zDeltaAbsoluteHi zDeltaLo)
                        \
                        \ and the original high byte of the signed z-axis length
                        \ is still in zDeltaHi

                        \ We now have both deltas, so we now can calculate the
                        \ angle of the hypotenuse of the triangle formed by
                        \ these axes, which is the projection of the 3D vector
                        \ from the viewer to the tile down onto the ground plane
                        \ (so imagine a light shining down from above, casting
                        \ the vector's shadow onto the y = 0 plane, and that's
                        \ the hypotenuse)

 JSR GetHypotenuseAngle \ Calculate the angle of the hypotenuse in the triangle
                        \ with the following non-hypotenuse sides:
                        \
                        \   * xDelta(Hi Lo)
                        \
                        \   * zDelta(Hi Lo)
                        \
                        \ and return the angle in angle(Hi Lo), the tangent in
                        \ angleTangent, the length of the longer side in
                        \ a(Hi Lo) and the length of the shorter side in
                        \ b(Hi Lo)

                        \ The angle of the hypotenuse is the yaw angle of the
                        \ 3D vector from the viewer to the tile corner we are
                        \ analysing, so store it in the table at
                        \ drawViewYaw(Hi Lo)
                        \
                        \ We also subtract the following:
                        \
                        \   * screenLeftYawHi from the high byte so the result
                        \     is the relative yaw angle from the left edge of
                        \     the screen, so the result is effectively a screen
                        \     x-coordinate where zero is the left screen edge
                        \
                        \   * yawAdjustmentLo from the low byte so if we are
                        \     drawing an object for updating, we include the
                        \     correct yaw offset to enable the object to be
                        \     drawn flush with the left edge of the screen
                        \     buffer (see the DrawUpdatedObject routine)

 LDY drawingTableIndex  \ Set Y to the drawing table index for this tile

 LDA angleLo            \ Set drawViewYaw(Hi Lo) for this tile to:
 SEC                    \
 SBC yawAdjustmentLo    \   angle(Hi Lo) - (screenLeftYawHi 0)
 STA drawViewYawLo,Y    \                - (0 yawAdjustmentLo)
                        \
                        \ starting with the low bytes

 LDA angleHi            \ And then the high bytes
 SBC screenLeftYawHi
 STA drawViewYawHi,Y

 JSR GetHypotenuse      \ Calculate the length of the hypotenuse in the triangle
                        \ with side lengths of a(Hi Lo) and b(Hi Lo) and angle
                        \ angleTangent, which are still set from the call to
                        \ GetHypotenuseAngle above to the values for the 3D
                        \ vector from the viewer to the tile corner we are
                        \ analysing
                        \
                        \ The hypotenuse length is returned in hypotenuse(Hi Lo)
                        \ so we can use it to calculate the pitch angle of the
                        \ viewer-to-tile vector in part 3

                        \ Fall through into part 2 to start the pitch angle
                        \ calculations

