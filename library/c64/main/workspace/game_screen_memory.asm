\ ******************************************************************************
\
\       Name: Game screen memory
\       Type: Workspace
\    Address: &7C00 to &7FE8
\   Category: Workspaces
\    Summary: Screen memory for the game screen, comprising five sets of 200
\             character numbers, one for each 40x5-character screen strip
\
\ ******************************************************************************

 ORG &7C00              \ Set the assembly address to &7C00

.screenStrip4

 SKIP 40 * 5            \ Character numbers for screen strip 4, covering
                        \ character rows 0 to 4

.screenStrip3

 SKIP 40 * 5            \ Character numbers for screen strip 3, covering
                        \ character rows 5 to 9

.screenStrip2

 SKIP 40 * 5            \ Character numbers for screen strip 2, covering
                        \ character rows 10 to 4

.screenStrip1

 SKIP 40 * 5            \ Character numbers for screen strip 1, covering
                        \ character rows 15 to 19

.screenStrip0

 SKIP 40 * 5            \ Character numbers for screen strip 0, covering
                        \ character rows 20 to 24

