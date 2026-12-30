\ ******************************************************************************
\
\       Name: TracePolygonEdge (Part 2 of 8)
\       Type: Subroutine
\   Category: Drawing polygons
\    Summary: Trace a polygon edge with a steep gradient by stepping along the
\             y-axis
\  Deep dive: Drawing filled polygons
\
\ ******************************************************************************

                        \ If we get here then xEdgeDelta < yEdgeDeltaLo, so the
                        \ y-axis delta is the biggest and the polygon edge has a
                        \ steep gradient
                        \
                        \ We therefore step along the y-axis one pixel at a time
                        \ and cumulatively add the gradient to calculate the
                        \ x-coordinate at each step

 STA tred13+2           \ Modify the instruction at tred13 to use the address in
 STY tred13+1           \ (A Y), so it becomes:
                        \
                        \   STX into address (xPolygonAddrHi yEdgeStartLo)
                        \
                        \ xPolygonAddrHi is set to the high byte of either
                        \ xPolygonLeft or xPolygonRight, and both of these
                        \ tables start on a page boundary, so this sets the
                        \ address to offset yEdgeStartLo within the table
                        \ specified by xPolygonAddrHi
                        \
                        \ We will decrement this address for each step along the
                        \ edge, so we step along the y-axis as we trace the edge

 STX tred12             \ Modify the instruction at tred12 to use the opcode
                        \ specified in X, so we have:
                        \
                        \   * DEX when xEdgeStartLo - xEdgeEndLo is positive
                        \
                        \   * INX when xEdgeStartLo - xEdgeEndLo is negative
                        \
                        \ We store the x-coordinate in X, so this ensures that:
                        \
                        \   * We step left when required with DEX, for when the
                        \     start point is to the right of the end point
                        \
                        \   * We step right when required with INX, for when the
                        \     start point is to the left of the end point
                        \
                        \ We will run this instruction when we need to step
                        \ along the x-axis, according to the cumulative value of
                        \ the slope error

 LDY yEdgeDeltaLo       \ Set Y = yEdgeDeltaLo + 1
 INY                    \
                        \ We can use this as a pixel counter when stepping along
                        \ the polygon edge's y-axis delta one pixel at a time,
                        \ as there are yEdgeDeltaLo + 1 pixels along the edge
                        \ (the additional one ensures we include the pixels at
                        \ both ends)

 LDA yEdgeDeltaLo       \ Set A = ~(yEdgeDeltaLo / 2)
 LSR A                  \
 EOR #&FF               \ We use A to keep track of the slope error, though I am
                        \ unsure of why we start with this value

 CLC                    \ Clear the C flag so the first addition we do in the
                        \ following loop will work correctly

                        \ We already ensured in part 1 that yEdgeStart(Hi Lo)
                        \ is positive, so the following check only matches
                        \ yEdgeStartHi when it's in the range 1 to 127

 LDX yEdgeStartHi       \ If 0 < yEdgeStartHi < 128 then the start point is
 BNE tred26             \ beyond the top of the screen, so jump to part 4 to
                        \ trace the edge from the start until it reaches the
                        \ screen, but without storing the results
                        \
                        \ When the tracing reaches the top of the screen, part 4
                        \ will jump into the loop below at tred14 to continue
                        \ the normal tracing process

 LDX xEdgeStartLo       \ Set X to the x-coordinate of the starting point, so we
                        \ can start tracing from the start of the edge

 JMP tred13             \ Jump into the middle of the loop at tred13

.tred11

 ADC xEdgeDelta         \ Add the x-axis delta to the slope error in A, so we
                        \ keep track of the slope error as we move along the
                        \ y-axis

 BCC tred13             \ If the addition didn't overflow then we have not moved
                        \ into a new x-coordinate with this step along the
                        \ y-axis, so jump to tred13 so we do not move along the
                        \ x-axis

                        \ If we get here then the addition overflowed and the
                        \ cumulative slope error along the x-axis has added up
                        \ to a whole pixel, so we now need to step along the
                        \ x-axis by a pixel

 SBC yEdgeDeltaLo       \ Set A = A - yEdgeDeltaLo
                        \
                        \ This updates the slope error in A
                        \
                        \ This subtraction works as we just passed through a
                        \ BCC, so we know the C flag is set

.tred12

 INX                    \ This instruction is modified above to:
                        \
                        \   * INX (if we are stepping right along the edge)
                        \
                        \   * DEX (if we are stepping left along the edge)
                        \
                        \ So in either case this steps us along the x-axis by
                        \ one pixel

.tred13

                        \ This is the entry point for the tracing loop and the
                        \ point where we record the current pixel in the edge
                        \ that we are tracing

IF _BBC_VERSION

 STX xPolygonRight+&9F  \ This instruction is modified above to the following:
                        \
                        \   STX into address (xPolygonAddrHi yEdgeStartLo)
                        \
                        \ So this stores the current x-coordinate as we step
                        \ along the edge, storing the coordinate in either the
                        \ xPolygonRight or xPolygonLeft table, and storing the
                        \ coordinate in the offset given by the y-coordinate
                        \ of the current position along the edge we are tracing
                        \
                        \ The original value of xPolygonRight+&9F is just
                        \ workspace noise left over from the assembly, and it is
                        \ modified before we get here

ELIF _C64_VERSION

 STX xPolygonLeft       \ This instruction is modified above to the following:
                        \
                        \   STX into address (xPolygonAddrHi yEdgeStartLo)
                        \
                        \ So this stores the current x-coordinate as we step
                        \ along the edge, storing the coordinate in either the
                        \ xPolygonRight or xPolygonLeft table, and storing the
                        \ coordinate in the offset given by the y-coordinate
                        \ of the current position along the edge we are tracing
                        \
                        \ The original value of xPolygonLeft is just workspace
                        \ noise left over from the assembly, and it is modified
                        \ before we get here

ENDIF

 DEC tred13+1           \ Decrement the low byte of the address in the
                        \ instruction above so that it points to the table
                        \ entry for the next y-coordinate down

 BEQ tred17             \ If we just decremented the low byte of the address to
                        \ zero then we have finished stepping along the y-axis,
                        \ so jump to tred17 to finish off

.tred14

 DEY                    \ Decrement the pixel counter in Y

 BNE tred11             \ Loop back to keep tracing the polygon edge until we
                        \ have worked our way through all the pixels along the
                        \ y-axis

                        \ If we get here then we have finished tracing the edge
                        \ and Y = 0, so we can now finish off

.tred15

 STY drawPolygon        \ Set drawPolygon = 0 so the polygon gets drawn

.tred16

 RTS                    \ Return from the subroutine

.tred17

 LDY #0                 \ Set Y = 0 to store as the value of drawPolygon so the
                        \ polygon gets drawn

 BEQ tred15             \ Jump to tred15 to set drawPolygon and return from the
                        \ subroutine (this BEQ is effectively a JMP as Y is
                        \ always zero)

