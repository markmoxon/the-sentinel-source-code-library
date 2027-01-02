\ ******************************************************************************
\
\       Name: Zero page
\       Type: Workspace
IF _BBC_VERSION
\    Address: &0000 to &008F
ELIF _C64_VERSION
\    Address: &0000 to &0091
ENDIF
\   Category: Workspaces
\    Summary: Lots of important variables are stored in the zero page workspace
\             as it is quicker and more space-efficient to access memory here
\
\ ******************************************************************************

 ORG &0000              \ Set the assembly address to &0000

IF _BBC_VERSION

.enemyObject

 SKIP 1                 \ The object number of the enemy to which we are
                        \ applying tactics in this iteration around the main
                        \ loop (0-7)

.currentObject

 SKIP 1                 \ The number of the object we are currently processing

ELIF _C64_VERSION

 SKIP 2                 \ These two bytes control the 6510 processor port

ENDIF

.xPolygonAddrHi

 SKIP 0                 \ The high byte of the address of the table where we
                        \ store the x-coordinate of the polygon line being
                        \ processed, so this is either HI(xPolygonLeft) or
                        \ HI(xPolygonRight)
                        \
                        \ This variable shares the same memory location as
                        \ edgeGazeDistance

.edgeGazeDistance

 SKIP 1                 \ The fractional distance along a tile edge that matches
                        \ the current position along the gaze vector
                        \
                        \ This variable shares the same memory location as
                        \ xPolygonAddrHi

.xTileViewer

 SKIP 1                 \ The tile x-coordinate of the viewer, but with the axes
                        \ rotated to match the orientation of the viewer, so we
                        \ can draw the landscape along the line of sight,
                        \ towards the viewer's tile

.yPolygonBottom

 SKIP 1                 \ The y-coordinate of the bottom of the polygon being
                        \ drawn (where higher y-coordinates are up the screen)

.drawingTableOffset

 SKIP 1                 \ The offset to use within the various drawing data
                        \ tables for the tile we are analysing

.yPolygonTop

 SKIP 0                 \ The y-coordinate of the top of the polygon being drawn
                        \ (where higher y-coordinates are up the screen)
                        \
                        \ This variable shares the same memory location as
                        \ tileAltitude

.tileAltitude

 SKIP 1                 \ The altitude of the tile that we are currently
                        \ processing
                        \
                        \ This variable shares the same memory location as
                        \ yPolygonTop

.bufferMinYawHi

 SKIP 1                 \ The minimum allowed yaw angle for points in the
                        \ current screen buffer (high byte)

.lastPanKeyPressed

 SKIP 1                 \ The direction of the last pan key that was pressed
                        \ (which may not still be held down)
                        \
                        \   * Bit 7 set = not currently panning
                        \
                        \   * 0 = pan right
                        \
                        \   * 1 = pan left
                        \
                        \   * 2 = pan up
                        \
                        \   * 3 = pan down

.panKeyBeingPressed

 SKIP 1                 \ The direction in which the player is currently panning
                        \
                        \   * Bit 7 set = not currently panning
                        \
                        \   * 0 = pan right
                        \
                        \   * 1 = pan left
                        \
                        \   * 2 = pan up
                        \
                        \   * 3 = pan down

.xPointDeltaHi

 SKIP 1                 \ Temporary storage for the high byte of the x-axis
                        \ delta between two polygon points

.playerObject

 SKIP 1                 \ The number of the player object

.yEdgeDeltaLo

 SKIP 0                 \ The difference in pitch angle between two polygon
                        \ points, i.e. the delta along the y-axis (low byte)
                        \
                        \ This variable shares the same memory location as
                        \ yAccuracyLo, zCounter and stashAddr

.yAccuracyLo

 SKIP 0                 \ The vertical accuracy for considering a tile as being
                        \ seen by the viewer, as a fractional part
                        \
                        \ The default for tiles is 128, so the gaze vector has
                        \ to be no more than 0.5 of a tile's height below the
                        \ tile or boulder surface for us to consider it as
                        \ potentially hitting the tile (though this test only
                        \ gets applied to boulders, as tiles have neighbouring
                        \ tiles whose surfaces will obscure the gaze vector
                        \ before it can reach the sides of the tile cube)
                        \
                        \ For the Sentinel's tile the accuracy is only 16, so
                        \ the gaze vector has to be more than 0.0625 of a tile's
                        \ height below the top of the Sentinel's tower (this
                        \ means we can't just look at the side of the tower and
                        \ perform an action on the Sentinel, unlike the boulder)
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeDeltaLo, zCounter and stashAddr

.zCounter

 SKIP 0                 \ A counter to iterate along tiles in the z-axis
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeDeltaLo, yAccuracyLo and stashAddr

.stashAddr

 SKIP 1                 \ The address of the four bytes in the secretCodeStash
                        \ that correspond to the landscape's secret code
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeDeltaLo, yAccuracyLo, zCounter, xEdgeDelta and
                        \ xCounter

.xEdgeDelta

 SKIP 0                 \ The scaled and signed x-axis delta between two polygon
                        \ points when tracing the polygon edges (single byte)
                        \
                        \ This variable shares the same memory location as
                        \ xCounter and stashAddr+1

.xCounter

 SKIP 1                 \ A counter to iterate along tiles in the x-axis
                        \
                        \ This variable shares the same memory location as
                        \ xEdgeDelta and stashAddr+1

.pointX

 SKIP 1                 \ Temporary storage for the number of point #X while
                        \ processing polygon lines

.yStoreTileView

 SKIP 0                 \ Temporary storage for Y so it can be preserved through
                        \ calls to GetTileViewAngles
                        \
                        \ This variable shares the same memory location as
                        \ playerTileObscured

.playerTileObscured

 SKIP 1                 \ Records when an enemy can see the player object but
                        \ can't see the tile that the player is on
                        \
                        \   * Bit 7 set = enemy can't see player object
                        \
                        \   * Bit 7 clear = enemy can see the player object but
                        \                   can't see the tile that the player
                        \                   is on, player object number is in
                        \                   bits 0 to 6
                        \
                        \ This variable shares the same memory location as
                        \ yStoreTileView

.screenBufferType

 SKIP 1                 \ The type of screen buffer that is currently being used
                        \
                        \   * 0 = left row buffer (for up/down pan)
                        \         for the first 256 bytes of the 320-byte row
                        \
                        \   * 1 = right row buffer (for up/down pan)
                        \         for the last 64 bytes of the 320-byte row
                        \
                        \   * 2 = column buffer (for left/right pan)
IF _C64_VERSION
                        \
                        \   * 3 = overflow buffer (for drawing objects that are
                        \         too wide to fit into the column buffer)
ENDIF

.bufferOriginHi

 SKIP 1                 \ The offset to add to yaw angles for the current screen
                        \ buffer to convert them from having the origin in the
                        \ buffer centre to having the origin on the left edge of
                        \ the buffer (high byte)

.bufferMaxYawHi

 SKIP 1                 \ The maximum allowed yaw angle for points in the
                        \ current screen buffer (high byte)

.ditherStore

 SKIP 1                 \ Temporary storage for use in the DitherScreenBuffer
                        \ routine

.targetVisibility

 SKIP 1                 \ Reports whether a target object is visible from an
                        \ enemy in the CheckEnemyGaze routine
                        \
                        \   * If the target object is a robot, then bit 6 will
                        \     be set if the robot object can be seen, even if
                        \     the robot's tile can't be seen
                        \
                        \   * Bit 7 will be set if the enemy can see the target
                        \     object's tile

.loopCounter

 SKIP 1                 \ A general-purpose loop counter

.yEdgeEndLo

 SKIP 1                 \ The y-coordinate of the end point in the polygon edge
                        \ being processed (low byte)

.traceStepCounter

 SKIP 0                 \ The number of steps in the ray-tracing process when
                        \ calculating tile visibility in the GetRowVisibility
                        \ routine
                        \
                        \ This variable shares the same memory location as
                        \ polygonEdgeCount

.polygonEdgeCount

 SKIP 1                 \ The number of sides in the polygon we are drawing,
                        \ which is one less than the number of points in the
                        \ polygon's point list (as the last point in the list
                        \ is always a repeat of the first point)
                        \
                        \ This will be three for a triangle or four for a
                        \ quadrilateral
                        \
                        \ This variable shares the same memory location as
                        \ traceStepCounter

.xEdgeStartLo

 SKIP 0                 \ The x-coordinate of the start point in the polygon
                        \ edge being processed (low byte)
                        \
                        \ This variable shares the same memory location as
                        \ xTileRow and xBlock

.xTileRow

 SKIP 0                 \ The tile x-coordinate of the tile we are analysing in
                        \ the GetRowVisibility routine
                        \
                        \ This variable shares the same memory location as
                        \ xEdgeStartLo and xBlock

.xBlock

 SKIP 1                 \ The tile x-coordinate of the tile we are analysing
                        \ when calculating the highest tile in a block
                        \
                        \ This variable shares the same memory location as
                        \ xEdgeStartLo and xBlock

.yTileRow

 SKIP 0                 \ The tile y-coordinate of the tile we are analysing in
                        \ the GetRowVisibility routine
                        \
                        \ This variable shares the same memory location as
                        \ polygonColours

.polygonColours

 SKIP 1                 \ The colours of the polygon that's being drawn in the
                        \ DrawPolygon routine
                        \
                        \   * Bits 2-3 = fill colour
                        \
                        \   * Bits 24-5 = edge colour
                        \
                        \ This variable shares the same memory location as
                        \ yTileRow

.yEdgeStartLo

 SKIP 0                 \ The y-coordinate of the start point in the polygon
                        \ edge being processed (low byte)
                        \
                        \ This variable shares the same memory location as
                        \ yPolygonLine, zTileRow and zBlock

.yPolygonLine

 SKIP 0                 \ The polygon y-coordinate of the pixel line being drawn
                        \ in the DrawPolygonLines routine
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeStartLo, zTileRow and zBlock

.zTileRow

 SKIP 0                 \ The tile z-coordinate of the tile we are analysing in
                        \ the GetRowVisibility routine
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeStartLo, yPolygonLine and zBlock

.zBlock

 SKIP 1                 \ The tile z-coordinate of the tile we are analysing
                        \ when calculating the highest tile in a block
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeStartLo, yPolygonLine and zTileRow

.quadrantOffset

 SKIP 1                 \ The offset into the drawing tables for the quadrant
                        \ containing the right edge of the viewing arc

.viewingArcRightYaw

 SKIP 0                 \ The yaw angle of the right edge of the viewing arc,
                        \ where the arc is 90 degrees wide
                        \
                        \ This variable shares the same memory location as
                        \ processAction

.processAction

 SKIP 1                 \ Defines the action to be applied to tile data by the
                        \ smoothing or processing routine
                        \
                        \ The value of this variable defines the action as
                        \ follows:
                        \
                        \   * The action that's applied to tile data by the
                        \     ProcessTileData routine
                        \
                        \   * The action that's applied to tile data by the
                        \     SmoothTileData routine
                        \
                        \ See the ProcessTileData and SmoothTileData routines
                        \ for details
                        \
                        \ This variable shares the same memory location as
                        \ viewingArcRightYaw

.zTileViewer

 SKIP 1                 \ The tile z-coordinate of the viewer, but with the axes
                        \ rotated to match the orientation of the viewer, so we
                        \ can draw the landscape along the line of sight,
                        \ towards the viewer's tile

.moreColumnsToFill

 SKIP 0                 \ Stores the number of extra columns we need to fill in
                        \ the FillScreen routine after filling up to 32 columns
                        \
                        \   * Bit 7 set = no extra columns required
                        \
                        \   * Bit 7 clear = contains the number of extra columns
                        \                   that we need to fill beyond the 32
                        \                   columns already filled
                        \
                        \ This variable shares the same memory location as
                        \ blackDotCounter, treeCounter, gazeCheckCounter and
                        \ horizontalEdges

.blackDotCounter

 SKIP 0                 \ A counter for black dots that are drawn in the screen
                        \ decaying routine
                        \
                        \ This variable shares the same memory location as
                        \ moreColumnsToFill, treeCounter, gazeCheckCounter and
                        \ horizontalEdges

.treeCounter

 SKIP 0                 \ A counter for the number of trees that are added to
                        \ the landscape in the SpawnTrees routine
                        \
                        \ This variable shares the same memory location as
                        \ moreColumnsToFill, blackDotCounter, gazeCheckCounter
                        \ and horizontalEdges

.gazeCheckCounter

 SKIP 0                 \ A counter for the number of checks that are performed
                        \ when following an enemy's gaze in CheckEnemyGaze
                        \
                        \ This variable shares the same memory location as
                        \ moreColumnsToFill, blackDotCounter, treeCounter and
                        \ horizontalEdges

.horizontalEdges

 SKIP 1                 \ A counter to keep track of how many polygon edges are
                        \ horizontal in the polygon we are drawing
                        \
                        \ This variable shares the same memory location as
                        \ moreColumnsToFill, blackDotCounter, treeCounter and
                        \ gazeCheckCounter

.yawAdjustmentLo

 SKIP 1                 \ A yaw adjustment to apply to the landscape drawing
                        \ process so that when we update objects on-screen, we
                        \ can yaw the viewer's gaze to the right to move the
                        \ left edge of the object to the left edge of the screen
                        \ so the object will fit into the screen buffer as
                        \ efficiently as possible (low byte)

.screenLeftYawHi

 SKIP 1                 \ The high byte of the yaw angle of the left edge of
                        \ the screen, reduced into the range of a single
                        \ 90-degree quadrant (so it's relative to the 90-degree
                        \ viewing arc)

.drawingTableIndex

 SKIP 1                 \ The index into the drawing tables for the tile being
                        \ analysed

.screenAddr

 SKIP 2                 \ Storage for a screen address

.xTile

 SKIP 1                 \ Tile corner x-coordinate
                        \
                        \ The tile corner coordinate along the x-axis, where the
                        \ x-axis goes from left to right across the screen, with
                        \ one x-coordinate per tile (so this is also the corner
                        \ number along the axis)
                        \
                        \ Each tile in the landscape is defined by a tile
                        \ corner (the "anchor") and the tile shape, with the
                        \ anchor being in the front-left corner of the tile,
                        \ nearest the origin
                        \
                        \ As a result we tend to use the terms "tile" and "tile
                        \ corner" interchangeably, depending on the context

.xTileToDraw

 SKIP 0                 \ The column number of the tile we are currently drawing
                        \
                        \ This variable shares the same memory location as
                        \ columnCounter

.columnCounter

 SKIP 1                 \ A counter for the number of columns to fill in the
                        \ FillScreen routine
                        \
                        \ This variable shares the same memory location as
                        \ xTileToDraw

.fillRowNumber

 SKIP 0                 \ The number of the character row we are currently
                        \ filling in the FillScreen routine
                        \
                        \   * 0 to 24 = we are filling this row number in
                        \               screen memory
                        \
                        \   * 25 to 49 = we are filling this row number in the
                        \                screen buffer (subtract 25 to get the
                        \                actual row number)
                        \
                        \ This variable shares the same memory location as
                        \ zTile

.zTile

 SKIP 1                 \ Tile corner z-coordinate
                        \
                        \ The tile corner coordinate along the z-axis, where the
                        \ z-axis goes into the screen, with one z-coordinate per
                        \ tile (so this is also the corner number along the
                        \ axis)
                        \
                        \ Each tile in the landscape is defined by a tile
                        \ corner (the "anchor") and the tile shape, with the
                        \ anchor being in the front-left corner of the tile,
                        \ nearest the origin
                        \
                        \ As a result we tend to use the terms "tile" and "tile
                        \ corner" interchangeably, depending on the context
                        \
                        \ This variable shares the same memory location as
                        \ fillRowNumber

.bitMask

 SKIP 1                 \ Used to return a bit mask from the GetTilesAtAltitude
                        \ routine that has a matching number of leading zeroes
                        \ as the number of tile blocks at a specific altitude

.bufferMinYawLo

 SKIP 1                 \ The minimum allowed yaw angle for points in the
                        \ current screen buffer (low byte)

.bufferOriginLo

 SKIP 1                 \ The offset to add to yaw angles for the current screen
                        \ buffer to convert them from having the origin in the
                        \ buffer centre to having the origin on the left edge of
                        \ the buffer (low byte)

.randomPixel

 SKIP 0                 \ Storage for a random value in the DrawRandomDots
                        \ routine to use as a random pixel number when drawing
                        \ dots
                        \
                        \ This variable shares the same memory location as
                        \ sightsByteAddr

.sightsByteAddr

 SKIP 2                 \ Storage for an address that loops through the pixel
                        \ bytes in screen memory where the sights appear, so the
                        \ sights can be drawn and removed using the contents of
                        \ the sights pixel byte stash
                        \
                        \ This variable shares the same memory location as
                        \ randomPixel

.polygonGoesRight

 SKIP 0                 \ A flag to record whether the polygon we are drawing
                        \ extends to the right of the screen buffer we are
                        \ drawing in
                        \
                        \   * Not 1 = at least one line in the polygon we just
                        \             drew extends past the right edge of the
                        \             buffer
                        \
                        \   * 1 = the default value
                        \
                        \ If we are drawing a polygon into the left row buffer
                        \ then a value of 1 prevents the DrawPolygon routine
                        \ from also drawing into the right row buffer
                        \
                        \ This variable shares the same memory location as
                        \ xVectorBot

.xVectorBot

 SKIP 1                 \ The x-coordinate of a vector (bottom byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ polygonGoesRight

.polygonGoesLeft

 SKIP 0                 \ A flag to record whether the polygon we are drawing
                        \ extends to the left of the screen buffer we are
                        \ drawing in
                        \
                        \   * Not 1 = at least one line in the polygon we just
                        \             drew extends past the left edge of the
                        \             buffer
                        \
                        \   * 1 = the default value
                        \
                        \ If we are drawing a polygon into the right row buffer
                        \ then a value of 1 prevents the DrawPolygon routine
                        \ from also drawing into the left row buffer
                        \
                        \ This variable shares the same memory location as
                        \ yVectorBot

.yVectorBot

 SKIP 1                 \ The y-coordinate of a vector (bottom byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ polygonGoesLeft

.zVectorBot

 SKIP 1                 \ The z-coordinate of a vector (bottom byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world

.xVectorLo

 SKIP 1                 \ The x-coordinate of a vector (low byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world

.xMinHorizontal

 SKIP 0                 \ A variable to keep track of the minimum x-coordinates
                        \ of any polygon edges that are horizontal in the
                        \ polygon we are drawing
                        \
                        \ This variable shares the same memory location as
                        \ yVectorLo

.yVectorLo

 SKIP 1                 \ The y-coordinate of a vector (low byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ xMinHorizontal

.xMaxHorizontal

 SKIP 0                 \ A variable to keep track of the maximum x-coordinates
                        \ of any polygon edges that are horizontal in the
                        \ polygon we are drawing
                        \
                        \ This variable shares the same memory location as
                        \ zVectorLo

.zVectorLo

 SKIP 1                 \ The z-coordinate of a vector (low byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ xMaxHorizontal

.xTileViewLeft

 SKIP 0                 \ The tile number at the left edge of the tile row we
                        \ are currently processing when drawing the landscape
                        \
                        \ This variable shares the same memory location as
                        \ cosVectorPitchLo

.cosVectorPitchLo

 SKIP 1                 \ The low byte of cos(vectorPitchAngle) when converting
                        \ pitch and yaw angles to Cartesian vectors
                        \
                        \ This variable shares the same memory location as
                        \ xTileViewLeft

.xTileViewRight

 SKIP 0                 \ The tile number at the right edge of the tile row we
                        \ are currently processing when drawing the landscape
                        \
                        \ This variable shares the same memory location as
                        \ cosVectorPitchHi

.cosVectorPitchHi

 SKIP 1                 \ The high byte of cos(vectorPitchAngle) when converting
                        \ pitch and yaw angles to Cartesian vectors
                        \
                        \ This variable shares the same memory location as
                        \ xTileViewRight

.xCoordBot

 SKIP 0                 \ The x-coordinate of an object or point (bottom byte)
                        \
                        \ Stored as a 24-bit value xCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ tileShapeOffset

.tileShapeOffset

 SKIP 1                 \ The tile shape we are drawing, amended to use as an
                        \ offset into the tileShapeColour table
                        \
                        \ This variable shares the same memory location as
                        \ xCoordBot

.yCoordBot

 SKIP 0                 \ The y-coordinate of an object or point (bottom byte)
                        \
                        \ Stored as a 24-bit value yCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ xBufferLeft

.xBufferLeft

 SKIP 1                 \ The left edge of the screen buffer in pixels
                        \
                        \ This variable shares the same memory location as
                        \ yCoordBot

.zCoordBot

 SKIP 0                 \ The z-coordinate of an object or point (bottom byte)
                        \
                        \ Stored as a 24-bit value zCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ xBufferRight

.xBufferRight

 SKIP 1                 \ The right edge of the screen buffer in pixels
                        \
                        \ This variable shares the same memory location as
                        \ zCoordBot

.xCoordLo

 SKIP 0                 \ The x-coordinate of an object or point (low byte)
                        \
                        \ Stored as a 24-bit value xCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ xTileViewLeftEdge

.xTileViewLeftEdge

 SKIP 1                 \ The tile number at the left edge of the visible
                        \ portion of the row we are currently processing when
                        \ drawing the landscape
                        \
                        \ This variable shares the same memory location as
                        \ xCoordLo

.yCoordLo

 SKIP 0                 \ The y-coordinate of an object or point (low byte)
                        \
                        \ Stored as a 24-bit value yCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ xTileViewRightEdge

.xTileViewRightEdge

 SKIP 1                 \ The tile number at the right edge of the visible
                        \ portion of the row we are currently processing when
                        \ drawing the landscape
                        \
                        \ This variable shares the same memory location as
                        \ yCoordLo

.zCoordLo

 SKIP 0                 \ The z-coordinate of an object or point (low byte)
                        \
                        \ Stored as a 24-bit value zCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ xEdgeEndLo

.xEdgeEndLo

 SKIP 1                 \ The x-coordinate of the end point in the polygon
                        \ edge being processed (low byte)
                        \
                        \ This variable shares the same memory location as
                        \ zCoordLo

.xEdgeDeltaLo

 SKIP 0                 \ The low byte of the scaled and signed x-axis delta
                        \ between two polygon points when tracing the polygon
                        \ edges
                        \
                        \ This variable shares the same memory location as
                        \ xCoordHi

.xCoordHi

 SKIP 1                 \ The x-coordinate of an object or point (high byte)
                        \
                        \ Stored as a 24-bit value xCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ xEdgeDeltaLo

.yCoordHi

 SKIP 0                 \ The y-coordinate of an object or point (high byte)
                        \
                        \ Stored as a 24-bit value yCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ polygonType

.polygonType

 SKIP 1                 \ Bits 6 and 7 determine the type of polygon to draw in
                        \ the DrawPolygon routine (the calling subroutine is in
                        \ brackets)
                        \
                        \   * %00xxxxxx = quadrilateral (DrawOneFaceTile)
                        \
                        \   * %01xxxxxx = object polygon (DrawObject)
                        \
                        \   * %10xxxxxx = first triangle (DrawTwoFaceTile)
                        \
                        \   * %11xxxxxx = second triangle (DrawTwoFaceTile)
                        \
                        \ This variable shares the same memory location as
                        \ yCoordHi

.zCoordHi

 SKIP 0                 \ The z-coordinate of an object or point (high byte)
                        \
                        \ Stored as a 24-bit value zCoord(Hi Lo Bot)
                        \
                        \ This variable shares the same memory location as
                        \ drawViewAngles

.drawViewAngles

 SKIP 1                 \ The address in drawViewAngles(1 0) of the pitch and
                        \ yaw angles of the tile and polygon points that we are
                        \ drawing in the landscape view
                        \
                        \ This variable shares the same memory location as
                        \ zCoordHi

.vectorYawAngleLo

 SKIP 1                 \ The yaw angle of a vector (low byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ drawViewAngles+1

.yEdgeStartHi

 SKIP 0                 \ The y-coordinate of the start point in the polygon
                        \ edge being processed (high byte)
                        \
                        \ This variable shares the same memory location as
                        \ vectorYawAngleHi

.vectorYawAngleHi

 SKIP 1                 \ The yaw angle of a vector (high byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeStartHi

.yEdgeEndHi

 SKIP 0                 \ The y-coordinate of the end point in the polygon edge
                        \ being processed (high byte)
                        \
                        \ This variable shares the same memory location as
                        \ vectorPitchAngleLo

.vectorPitchAngleLo

 SKIP 1                 \ The pitch angle of a vector (low byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeEndHi

.scaleFactor

 SKIP 0                 \ The scale factor for the x-axis and y-axis deltas when
                        \ fitting them into single-byte numbers during the
                        \ tracing of polygon edges
                        \
                        \ This variable shares the same memory location as
                        \ vectorPitchAngleHi

.vectorPitchAngleHi

 SKIP 1                 \ The pitch angle of a vector (high byte)
                        \
                        \ For example, this is used to store the vector from the
                        \ player's eyes to the sights within the 3D world
                        \
                        \ This variable shares the same memory location as
                        \ scaleFactor

.xEdgeStartHi

 SKIP 1                 \ The x-coordinate of the start point in the polygon
                        \ edge being processed (high byte)

.xEdgeEndHi

 SKIP 1                 \ The x-coordinate of the end point in the polygon
                        \ edge being processed (high byte)

.xEdgeDeltaHi

 SKIP 1                 \ The high byte of the scaled and signed x-axis delta
                        \ between two polygon points when tracing the polygon
                        \ edges

 SKIP 1                 \ This byte appears to be unused

.triangleStartPoint

 SKIP 1                 \ The number of the starting point for the tile shape
                        \ being drawn

 SKIP 4                 \ These bytes appear to be unused

.polygonEdge

 SKIP 1                 \ The number the side of the polygon that we are
                        \ currently processing

.viewingQuadrantOpp

 SKIP 1                 \ The opposite quadrant number to that containing the
                        \ right edge of the viewing arc

.objTypeToAnalyse

 SKIP 1                 \ The type of the object being analysed in the
                        \ GetObjectAngles routine

 SKIP 1                 \ This byte appears to be unused

.polygonNumber

 SKIP 0                 \ A counter for the polygon number as we work through
                        \ the polygons in an object when drawing the object
                        \
                        \ This variable shares the same memory location as
                        \ pointNumber

.pointNumber

 SKIP 1                 \ A counter for the point number as we work through the
                        \ points in an object when calculating the point's
                        \ angles
                        \
                        \ This variable shares the same memory location as
                        \ polygonNumber

.objectLastPolygon

 SKIP 0                 \ The number of the last polygon in the object being
                        \ drawn
                        \
                        \ This variable shares the same memory location as
                        \ objectLastPoint

.objectLastPoint

 SKIP 1                 \ The number of the last point in the object being drawn
                        \
                        \ This variable shares the same memory location as
                        \ objectLastPolygon

.pitchDeltaLo

 SKIP 1                 \ The delta between two pitch angles (low byte)

.maxPitchAngle

 SKIP 1                 \ The maximum pitch angle that fits into the current
                        \ screen buffer

.minPitchAngle

 SKIP 1                 \ The minimum pitch angle that fits into the current
                        \ screen buffer

.drawingPhaseCount

 SKIP 1                 \ A phase counter for objects that need to be drawn in
                        \ multiple phases

.currentPixelByte

 SKIP 1                 \ The original contents of the screen behind the right
                        \ edge of the polygon being drawn

.screenOrBuffer

 SKIP 1                 \ Controls whether the graphics routines draw directly
                        \ onto the screen, or into the screen buffer
                        \
                        \   * 0 = draw directly into screen memory
                        \
                        \   * 25 = draw into the screen buffer

.xPolygonRightEdge

 SKIP 1                 \ The screen x-coordinate of the right edge of the
                        \ polygon being drawn

.screenRowCounter

 SKIP 1                 \ A counter for filling screen rows in the FillScreen
                        \ routine

.polygonFillPixels

 SKIP 1                 \ A pixel byte containing four pixels set to the fill
                        \ colour for the polygon we are drawing

.objectGazeYawLo

 SKIP 1                 \ The difference in the yaw angle of the viewer's gaze
                        \ and the yaw angle (i.e. the gaze) of the object being
                        \ analysed (low byte)

.objectGazeYawHi

 SKIP 1                 \ The difference in the yaw angle of the viewer's gaze
                        \ and the yaw angle (i.e. the gaze) of the object being
                        \ analysed (low byte)

 SKIP 1                 \ This byte appears to be unused

.bLo

 SKIP 1                 \ The low byte of the opposite side of a triangle when
                        \ calculating the hypotenuse

.bHi

 SKIP 1                 \ The high byte of the opposite side of a triangle when
                        \ calculating the hypotenuse

.tileDataPage

 SKIP 2                 \ The address of the tileData page containing the
                        \ current tile's data

.considerObjects

 SKIP 0                 \ Controls whether the GetTileAltitude routine takes
                        \ platform objects into consideration when calculating
                        \ tile altitudes (bit 7) and returns details about the
                        \ gaze vector (bit 6)
                        \
                        \   * Bit 7 set = if the tile contains a platform object
                        \                 or a tree, include this in the tile
                        \                 calculations
                        \
                        \   * Bit 6 set = tile contains a platform object and
                        \                 the gaze vector is passing close by
                        \                 the platform object but not hitting it
                        \
                        \ See the GetTileAltitude routine for details
                        \
                        \ This variable shares the same memory location as
                        \ secondAxis

.secondAxis

 SKIP 1                 \ The number of the second axis to calculate in the
                        \ GetRotationMatrix routine
                        \
                        \ This variable shares the same memory location as
                        \ considerObjects

.xBufferWidth

 SKIP 1                 \ The width in pixels of the screen buffer

.fromAddr

 SKIP 2                 \ An address, typically used as a source address when
                        \ copying

.toAddr

 SKIP 2                 \ An address, typically used as a destination address
                        \ when copying

.viewingQuadrantx4

 SKIP 0                 \ The quadrant number containing the right edge of the
                        \ viewing arc, multiplied by 4, for use when calculating
                        \ the number of faces in a tile in DrawSlopingTile
                        \
                        \ This variable shares the same memory location as
                        \ smoothingAction

.smoothingAction

 SKIP 1                 \ The action that's applied to tile data by the
                        \ SmoothTileData routine
                        \
                        \ See the SmoothTileData routine for details
                        \
                        \ This variable shares the same memory location as
                        \ viewingQuadrantx4

.H

 SKIP 1                 \ Temporary storage, used in the maths routines

.RR

 SKIP 1                 \ Temporary storage, used in the maths routines

.SS

 SKIP 1                 \ Temporary storage, used in the maths routines

.PP

 SKIP 1                 \ Temporary storage, used in the maths routines

.QQ

 SKIP 1                 \ Temporary storage, used in the maths routines

.xPolygonPointScale

 SKIP 1                 \ A flag to record whether the pixel x-coordinate of the
                        \ polygon points being processed fit into one or two
                        \ bytes
                        \
                        \   * Bit 6 clear = x-coordinates fit into one byte at
                        \                   xPolygonPointLo
                        \
                        \   * Bit 6 set = x-coordinates fit into two bytes at
                        \                 xPolygonPoint(Hi Lo)
                        \
                        \ The same number of bytes is used to store all of the
                        \ points in a polygon, so two bytes will be used for the
                        \ x-coordinates if any one of the coordinates needs the
                        \ extra byte, even if it's only one point

.screenAddrHi

IF _BBC_VERSION

 SKIP 1                 \ The high byte of the screen memory address in the
                        \ ScrollPlayerView routine

ELIF _C64_VERSION

 SKIP 1                 \ This variable is unused in this version of The
                        \ Sentinel

ENDIF

.viewingObject

 SKIP 0                 \ The number of the viewing object
                        \
                        \ This can be the object that is viewing the landscape,
                        \ the enemy object scanning for targets, the viewer of
                        \ the title screen or the game over screen, and so on
                        \
                        \ This variable shares the same memory location as
                        \ enemyCounter

.enemyCounter

 SKIP 1                 \ Used as a loop counter when adding enemies to the
                        \ landscape
                        \
                        \ This variable shares the same memory location as
                        \ viewingObject

.objectToAnalyse

 SKIP 1                 \ The number of the object to analyse in the
                        \ GetObjectAngles routine

.P

 SKIP 1                 \ Temporary storage, used in a number of places

.Q

 SKIP 1                 \ Temporary storage, used in a number of places

.R

 SKIP 1                 \ Temporary storage, used in a number of places

.S

 SKIP 1                 \ Temporary storage, used in a number of places

.T

 SKIP 1                 \ Temporary storage, used in a number of places

.U

 SKIP 1                 \ Temporary storage, used in a number of places

.yEdgeDeltaHi

 SKIP 0                 \ The difference in pitch angle between two polygon
                        \ points, i.e. the delta along the y-axis (high byte)
                        \
                        \ This variable shares the same memory location as V

.V

 SKIP 1                 \ Temporary storage, used in a number of places
                        \
                        \ This variable shares the same memory location as
                        \ yEdgeDeltaHi

.W

 SKIP 1                 \ Temporary storage, used in a number of places

.G

 SKIP 1                 \ Temporary storage, used in a number of places

.yPlatformLo

 SKIP 1                 \ The low byte of the altitude of the Sentinel's tower
                        \ or boulder when returning tile data from the
                        \ GetTileAltitude routine

.aLo

 SKIP 1                 \ The low byte of the adjacent side of a triangle when
                        \ calculating the hypotenuse

.aHi

 SKIP 1                 \ The high byte of the adjacent side of a triangle when
                        \ calculating the hypotenuse

.hypotenuseLo

 SKIP 1                 \ The low byte of the hypotenuse of a triangle

.hypotenuseHi

 SKIP 1                 \ The high byte of the hypotenuse of a triangle

.angleTangent

 SKIP 1                 \ The tangent of an angle in a right-angled triangle

.tileIsOnScreen

 SKIP 0                 \ Information on whether a tile is fully on-screen,
                        \ partially on-screen or fully off-screen
                        \
                        \ This variable shares the same memory location as
                        \ drawPolygon

.drawPolygon

 SKIP 1                 \ A flag to record whether the polygon we are currently
                        \ processing contains any visible pixels, so it can be
                        \ used to control whether we actually draw the polygon
                        \
                        \   * Non-zero = do not draw the polygon
                        \
                        \   * Zero = do draw the polygon
                        \
                        \ This variable shares the same memory location as
                        \ tileIsOnScreen

.xDeltaLo

 SKIP 1                 \ The difference between two x-coordinates (low byte)

.yDeltaLo

 SKIP 1                 \ The difference between two y-coordinates (low byte)

.zDeltaLo

 SKIP 1                 \ The difference between two z-coordinates (low byte)

.xDeltaAbsoluteHi

 SKIP 1                 \ The absolute difference between two x-coordinates
                        \ (high byte), i.e. |xDeltaHi|

.yDeltaHi

 SKIP 1                 \ The difference between two y-coordinates (high byte)

.zDeltaAbsoluteHi

 SKIP 1                 \ The absolute difference between two z-coordinates
                        \ (high byte), i.e. |zDeltaHi|

.xDeltaHi

 SKIP 0                 \ The difference between two x-coordinates (high byte)
                        \
                        \ This variable shares the same memory location as
                        \ xVectorHi

.xVectorHi

 SKIP 1                 \ The x-coordinate of a vector (high byte)
                        \
                        \ For example, this is used to when ray-tracing from the
                        \ player to tile corners in GetRowVisibility
                        \
                        \ This variable shares the same memory location as
                        \ xDeltaHi

.yVectorHi

 SKIP 1                 \ The y-coordinate of a vector (high byte)
                        \
                        \ For example, this is used to when ray-tracing from the
                        \ player to tile corners in GetRowVisibility

.zVectorHi

 SKIP 0                 \ The z-coordinate of a vector (high byte)
                        \
                        \ For example, this is used to when ray-tracing from the
                        \ player to tile corners in GetRowVisibility
                        \
                        \ This variable shares the same memory location as
                        \ zDeltaHi

.zDeltaHi

 SKIP 1                 \ The difference between two z-coordinates (high byte)
                        \
                        \ This variable shares the same memory location as
                        \ zVectorHi

 SKIP 1                 \ This byte appears to be unused

.angleLo

 SKIP 1                 \ The high byte of an angle

.angleHi

 SKIP 1                 \ The low byte of an angle

 SKIP 1                 \ This byte appears to be unused

.pitchDeltaHi

 SKIP 1                 \ The delta between two pitch angles (high byte)

.sinA

 SKIP 1                 \ The result of the sin(A) calculation in the
                        \ GetSineAndCosine routine

.cosA

 SKIP 1                 \ The result of the cos(A) calculation in the
                        \ GetSineAndCosine routine

IF _C64_VERSION

.enemyObject

 SKIP 1                 \ The object number of the enemy to which we are
                        \ applying tactics in this iteration around the main
                        \ loop (0-7)

.currentObject

 SKIP 1                 \ The number of the object we are currently processing

.xByteOffset

 SKIP 2                 \ The offset into each character set caused by the
                        \ current amount of scrolling, in terms of bytes in
                        \ the x-axis, i.e. xByteOffset = xCharacterOffset * 8
                        \
                        \ This is calculated from the value of xCharacterOffset
                        \ in the ShowBufferColumn and ShowBufferRow routines

.xScreenOffset

 SKIP 1                 \ The current amount of scrolling in terms of characters
                        \ in the x-axis, i.e. character columns
                        \
                        \ This is the equivalent to the offset within character
                        \ memory of the origin at the top-left of the visible
                        \ screen (or, in BBC Micro terms, the amount of hardware
                        \ scrolling being applied horizontally)

.yScreenOffset

 SKIP 1                 \ The current amount of scrolling in terms of characters
                        \ in the y-axis, i.e. character rows
                        \
                        \ This is the equivalent to the offset within character
                        \ memory of the origin at the top-left of the visible
                        \ screen (or, in BBC Micro terms, the amount of hardware
                        \ scrolling being applied vertically)

.xCharacterOffset

 SKIP 1                 \ The offset within screen memory of the first character
                        \ from each character set, which changes depending on
                        \ the amount of scrolling
                        \
                        \ This is given in terms of characters in the x-axis,
                        \ i.e. character columns, relative to the start of each
                        \ screen strip (so that's relative to the starting point
                        \ for a new landscape view)
                        \
                        \ This is calculated from the value of xScreenOffset in
                        \ the UpdateScreenOffset routine

.yCharacterOffset

 SKIP 1                 \ The offset within screen memory of the first character
                        \ from each character set, which changes depending on
                        \ the amount of scrolling
                        \
                        \ This is given in terms of characters in the y-axis,
                        \ i.e. character rows, relative to the start of each
                        \ screen strip (so that's relative to the starting point
                        \ for a new landscape view)
                        \
                        \ This is calculated from the value of yScreenOffset in
                        \ the UpdateScreenOffset routine

.rowCounter

 SKIP 1                 \ A counter for character rows in the screen buffers as
                        \ we copy bitmap data from the buffers to the character
                        \ sets in the ShowBufferColumn routine

.toAddr2

 SKIP 2                 \ The address of the duplicate character definitions in
                        \ the character sets that we use to ensure a smooth
                        \ transition between sets in the raster interrupt, as
                        \ used by the ShowBufferRow and CopyTo2Characters
                        \ routines

.xSightsSprite

 SKIP 1                 \ The x-coordinate of the sights to use when positioning
                        \ the sights sprite (in the range 0 to 160)

.ySightsSprite

 SKIP 1                 \ The y-coordinate of the sights to use when positioning
                        \ the sights sprite (in the range 0 to 256)

.pixelByteToDither

 SKIP 1                 \ A random pixel byte in a character row in the screen
                        \ buffer to use when dithering an object to the screen

.L009E

 SKIP 1                 \ ???

.L009F

 SKIP 2                 \ ???

.L00A1

 SKIP 2                 \ ???

.randomGenerator2p1

 SKIP 1                 \ The middle byte of the 24-bit generator in
                        \ randomGenerator2(2 1 0) that's used when dithering
                        \ the screen buffer onto the screen
                        \
                        \ randomGenerator2p1 is effectively randomGenerator2+1

.randomGenerator2p2

 SKIP 1                 \ The high byte of the 24-bit generator in
                        \ randomGenerator2(2 1 0) that's used when dithering
                        \ the screen buffer onto the screen
                        \
                        \ randomGenerator2p2 is effectively randomGenerator2+2

.shiftGenerator2

 SKIP 3                 \ The shifted random generator in shiftGenerator2(2 1 0)
                        \ that's used when dithering the screen buffer onto the
                        \ screen

.angle1LoAddr

 SKIP 2                 \ The address of the angle1Lo table, which caches the
                        \ low byte of each tile corner's yaw angle from the
                        \ perspective of the player

.angle1HiAddr

 SKIP 2                 \ The address of the angle1Hi table, which caches the
                        \ high byte of each tile corner's yaw angle from the
                        \ perspective of the player

.angle2LoAddr

 SKIP 2                 \ The address of the angle2Lo table, which caches the
                        \ low byte of each tile corner's pitch angle from the
                        \ perspective of the player

.angle2HiAddr

 SKIP 2                 \ The address of the angle2Hi table, which caches the
                        \ high byte of each tile corner's pitch angle from the
                        \ perspective of the player

.pitchAdjustment

 SKIP 2                 \ ???

.gameLeftYawHi

 SKIP 1                 \ The high byte of the yaw angle of the left edge of
                        \ the screen during gameplay

.soundIRQ

 SKIP 1                 \ A toggle to determine whether the current interrupt
                        \ should update the sound effects in the SID ship, so
                        \ we only update the sound every other frame

 ORG &00F0

.characterFont

 SKIP 2                 \ The address of the character definition returned by
                        \ the OSWORD 10 call in HandleOSWORD10

.osword10Block

 SKIP 2                 \ The address of the parameter block passed to the
                        \ OSWORD 10 call, as implemented in HandleOSWORD10

.screenBitmap

 SKIP 2                 \ ???

.osword7Block

 SKIP 2                 \ The address of the parameter block passed to the
                        \ OSWORD 7 call, as implemented in HandleOSWORD7

ENDIF

