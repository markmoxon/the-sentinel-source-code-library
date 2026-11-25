\ ******************************************************************************
\
\       Name: Stack variables
\       Type: Workspace
\    Address: &0100 to &01BF
\   Category: Workspaces
\    Summary: Variables that share page 1 with the stack
\
\ ******************************************************************************

 ORG &0100              \ Set the assembly address to &0100

.objectFlags

 SKIP 64                \ Object flags for up to 64 objects
                        \
                        \   * Bits 0-5 = the number of the object beneath this
                        \                one, if bit 6 is set (0 to 63)
                        \
                        \   * Bit 6 = is this object stacked on top of another
                        \             object?
                        \
                        \       * Clear = no
                        \
                        \       * Set = this object is on top of another object
                        \               and the number of the object beneath
                        \               this one is in bits 0-5
                        \
                        \   * Bit 7 = has this object number been allocated to
                        \             an object or is it unused?
                        \
                        \       * Clear = this object number has been allocated
                        \                 to an object
                        \
                        \       * Set = this object number is unused

.objectPitchAngle

 SKIP 64                \ The pitch angle for each object (i.e. the vertical
                        \ direction in which they are facing)

.tileViewData

 SKIP 0                 \ The tile data for tiles in the current landscape view
                        \
                        \ This variable shares the same memory location as
                        \ oddVisibility and evenVisibility

.oddVisibility

 SKIP 32                \ The visibility of tile corners in odd rows as they
                        \ are processed by the GetRowVisibility routine
                        \
                        \   * 0 = tile corner is not visible
                        \
                        \   * &FF = tile corner is visible
                        \
                        \ This variable shares the same memory location as
                        \ tileViewData

.evenVisibility

 SKIP 32                \ The visibility of tile corners in even rows as they
                        \ are processed by the GetRowVisibility routine
                        \
                        \   * 0 = tile corner is not visible
                        \
                        \   * &FF = tile corner is visible
                        \
                        \ This variable shares the same memory location as
                        \ tileViewData

