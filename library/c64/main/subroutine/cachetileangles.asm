\ ******************************************************************************
\
\       Name: CacheTileAngles
\       Type: Subroutine
\   Category: Drawing the landscape
\    Summary: Cache the pitch and yaw angles for all tile corners, for use by
\             the GetTileViewAngles routine
\
\ ------------------------------------------------------------------------------
\
\ This routine contains code from the GetTileViewAngles and GetPitchAngleDelta
\ routines. It calculates the pitch and yaw angles for each tile corner in the
\ landscape from the perspective of the viewing object (i.e. the player), and
\ stores the results in the cache tables at angle1(Hi Lo) and angle2(Hi Lo).
\
\ The BBC Micro version recalculates these angles on the fly for each tile row,
\ but the Commodore 64 has enough memory to cache the angles for every tile on
\ the landscape, which speeds up the calculation.
\
\ ******************************************************************************

.CacheTileAngles

 LDX viewingObject      \ Set X to the number of the object that is viewing the
                        \ landscape

 LDA xObject,X          \ Set (xTileViewer, zTileViewer) = (x, z)
 STA xTileViewer        \
 LDA zObject,X          \ where object #X is on tile (x, z)
 STA zTileViewer

 LDA #31                \ Set zTile = 31 so we start iterating from the back row
 STA zTile              \ (so zTile iterates from 31 to 0 in the outer loop)

.cang1

 LDA #31                \ Set xTile = 31 so we start iterating from the right
 STA xTile              \ end of the current row (so xTile iterates from 31 to 0
                        \ in the inner loop)

 JSR ProcessSound       \ Process any sounds or music that are being made in the
                        \ background

.cang2

 LDA #128               \ Set the low byte of xDelta(Hi Lo) to 128
 STA xDeltaLo

 STA zDeltaLo           \ Set the low byte of zDelta(Hi Lo) to 128

 CLC                    \ Set the high byte of xDelta(Hi Lo) to the following:
 LDA xTile              \ following:
 SBC xTileViewer        \
 STA xDeltaHi           \   xTile - xTileViewer - 1
                        \
                        \ Setting the low byte of xDelta to 128 effectively adds
                        \ 0.5 to the result, so we get this:
                        \
                        \   xDelta(Hi Lo) = xTile - xTileViewer - 0.5
                        \
                        \ So this is the delta along the x-axis between the
                        \ viewer and the tile that we are analysing

 BPL cang3              \ If the result is positive then jump to cang3 to skip
                        \ the following

 LDA #0                 \ Negate the result to make it positive, so we now have:
 SEC                    \
 SBC xDeltaLo           \   (A xDeltaLo) = |xTile - xTileViewer - 0.5|
 STA xDeltaLo
 LDA #0
 SBC xDeltaHi

.cang3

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

 CLC                    \ Set the high byte of zDelta(Hi Lo) to the
 LDA zTile              \ following:
 SBC zTileViewer        \
 STA zDeltaHi           \   zTile - zTileViewer - 1
                        \
                        \ Setting the low byte of zDelta to 128 (which we did
                        \ above) effectively adds 0.5 to the result, so we get
                        \ this:
                        \
                        \   zDelta(Hi Lo) = zTile - zTileViewer - 0.5
                        \
                        \ So this is the delta along the z-axis between the
                        \ viewer and the tile that we are analysing

 BPL cang4              \ If the result is positive then jump to cang4 to skip
                        \ the following

 LDA #0                 \ Negate the result to make it positive, so we now have:
 SEC                    \
 SBC zDeltaLo           \   (A zDeltaLo) = |zTile - zTileViewer - 0.5|
 STA zDeltaLo
 LDA #0
 SBC zDeltaHi

.cang4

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
                        \ analysing, so this is the first angle that we want to
                        \ cache
                        \
                        \ In order to do this, we need to calculate the position
                        \ within the cache tables where we can store the angle
                        \
                        \ We have the tile coordinates for the tile that we are
                        \ analysing, but they're in 3D world coordinates in
                        \ (xTile, zTile)
                        \
                        \ We can convert these into a table offset using the
                        \ same code as the GetTileData routine
                        \
                        \ In the following comments I will refer to (X, Y) as
                        \ (xTile, zTile), just as in GetTileData, as that's a
                        \ bit easier to follow than X and Y

 LDA xTile              \ Set Y = (xTile << 3 and %11100000) + zTile
 ASL A                  \       = (xTile >> 2 and %00000111) << 5 + zTile
 ASL A                  \       = (xTile div 4) * &20 + zTile
 ASL A                  \
 AND #%11100000         \ We also store Y in drawingTableIndex
 ORA zTile
 STA drawingTableIndex
 TAY

 LDA xTile              \ Set A = bits 0-1 of xTile
 AND #%00000011         \       = xTile mod 4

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

 LDA angleLo            \ Now that we have the addresses of the cache tables and
 STA (angle1LoAddr),Y   \ the offset in Y, we can cache the yaw angle that we
 LDA angleHi            \ calculated above, which is in angle(Hi Lo)
 STA (angle1HiAddr),Y

                        \ We have calcuated the yaw angle, so now we move on to
                        \ the pitch angle

 JSR GetHypotenuse      \ Calculate the length of the hypotenuse in the triangle
                        \ with side lengths of a(Hi Lo) and b(Hi Lo) and angle
                        \ angleTangent, which are still set from the call to
                        \ GetHypotenuseAngle above to the values for the 3D
                        \ vector from the viewer to the tile corner we are
                        \ analysing
                        \
                        \ The hypotenuse length is returned in hypotenuse(Hi Lo)
                        \ so we can use it to calculate the pitch angle below

 LDA (tileDataPage),Y   \ Set A to the tile data for the tile anchored at
                        \ (xTile, zTile)

 CMP #%11000000         \ If both bits 6 and 7 are set in the tile data then the
 BCC cang6              \ tile we are analysing contains an object, in which
                        \ case keep going, otherwise there is no object on the
                        \ tile so jump to cang6

.cang5

                        \ If we get here then the tile we are analysing contains
                        \ an object and the tile data is in A

 AND #%00111111         \ Because the tile has an object on it, the tile data
 TAY                    \ contains the number of the top object on the tile in
                        \ bits 0 to 5, so extract the object number into Y (so
                        \ the tile effectively contains object #Y)

 LDA objectFlags,Y      \ Set A to the object flags for the object on the tile

 CMP #%01000000         \ If bit 6 of the object flags for object #Y is set
 BCS cang5              \ then object #Y is stacked on top of another object,
                        \ and that object number is in bits 0 to 5 of the object
                        \ flags, so jump to cang5 to extract that object number
                        \ from A and check the flags again (so this works down
                        \ through the stack of objects until we reach the object
                        \ at the bottom of the stack)

 LDA yObjectHi,Y        \ At this point we have reached the object on the tile
                        \ itself, so set A to the y-coordinate of that object,
                        \ which will be the tile altitude

 JMP cang7              \ Jump to cang7 to keep going

.cang6


                        \ If we get here then the tile we are analysing does not
                        \ contain an object and the tile data is in A, with Y
                        \ containing the index offset of the tile data from
                        \ tileDataPage(1 0)

 LSR A                  \ The high nibble of the tile data contains the altitude
 LSR A                  \ of the tile's anchor, so shift this into A
 LSR A
 LSR A

.cang7

 STA U                  \ Set U to the tile altitude in A

 LDX viewingObject      \ Set X to the number of the object that is viewing the
                        \ landscape

                        \ We now calculate the pitch angle of the vector from
                        \ the viewer to the tile corner using the same algorithm
                        \ as the GetPitchAngleDelta routine

 LDA #0                 \ Set xDelta(Hi Lo) = (U 0) - y-coordinate of object #X
 SEC                    \
 SBC yObjectLo,X        \ We set U above to the altitude of the tile that we are
 STA xDeltaLo           \ analysing, so xDelta(Hi Lo) now contains the vertical
 LDA U                  \ distance between the viewer and the tile we are
 SBC yObjectHi,X        \ analysing
 STA xDeltaHi

 BPL cang8              \ If the high byte is positive, jump to cang8 to skip
                        \ the following

 LDA #0                 \ Negate the result to make it positive, so we now have:
 SEC                    \
 SBC xDeltaLo           \   (A xDeltaLo) = |xDeltaHi xDeltaLo|
 STA xDeltaLo
 LDA #0
 SBC xDeltaHi

.cang8

 STA xDeltaAbsoluteHi   \ Set xDeltaAbsoluteHi = |xDeltaHi|
                        \
                        \ So we now have the absolute delta in:
                        \
                        \   (xDeltaAbsoluteHi xDeltaLo)
                        \
                        \ and the original high byte of the signed delta is
                        \ still in xDeltaHi

 LDA hypotenuseLo       \ Set (zDeltaAbsoluteHi zDeltaLo) to the length of the
 STA zDeltaLo           \ hypotenuse hypotenuse(Hi Lo)
 LDA hypotenuseHi
 STA zDeltaAbsoluteHi

 LDA #0                 \ Set zDeltaHi to make the sign of zDelta positive in
 STA zDeltaHi           \ the call to GetHypotenuseAngle

 JSR GetHypotenuseAngle \ Calculate the angle of the hypotenuse in the triangle
                        \ with the following non-hypotenuse sides:
                        \
                        \   * xDelta(Hi Lo)
                        \
                        \   * zDelta(Hi Lo)
                        \
                        \ which are set as follows:
                        \
                        \   * (A xDeltaLo)
                        \
                        \   * hypotenuse(Hi Lo)
                        \
                        \ and return the angle in angle(Hi Lo), the tangent in
                        \ angleTangent, the length of the longer side in
                        \ a(Hi Lo) and the length of the shorter side in
                        \ b(Hi Lo)
                        \
                        \ The angle in angle(Hi Lo) is the pitch angle of the
                        \ vector from the viewer to the tile corner

 LDY drawingTableIndex  \ Set Y to the offset within the cache table where we
                        \ want to store the pitch angle

 LDA angleHi            \ Set A to the high byte of the result in angle(Hi Lo)

 PHP                    \ Store the status flags from the calculation

 LSR A                  \ Set angle(Hi Lo) = angle(Hi Lo) / 16
 ROR angleLo            \
 LSR A                  \ The division by 16 converts the value from screen
 ROR angleLo            \ pixels into a pitch angle
 LSR A
 ROR angleLo
 LSR A
 ROR angleLo

 PLP                    \ If result is negative, set top four bits of A
 BPL cang9
 ORA #%11110000

.cang9

 STA (angle2HiAddr),Y   \ Cache the pitch angle in the angle2(Hi Lo) table
 LDA angleLo
 STA (angle2LoAddr),Y

 DEC xTile              \ Decrement the tile x-coordinate in the inner loop

 BMI cang10             \ Loop back to cang2 until we have processed all the
 JMP cang2              \ tile corners in the tile row at z-coordinate zTile,
                        \ working from right to left

.cang10

 DEC zTile              \ Decrement the tile z-coordinate in the outer loop

 BMI cang11             \ Loop back to cang1 until we have processed all the
 JMP cang1              \ tile corners in the landscape

.cang11

 RTS                    \ Return from the subroutine

