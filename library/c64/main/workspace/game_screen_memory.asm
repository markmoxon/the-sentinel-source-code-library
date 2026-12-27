\ ******************************************************************************
\
\       Name: Game screen memory
\       Type: Workspace
\    Address: &7C00 to &7FE8
\   Category: Workspaces
\    Summary: Screen memory for the game screen, comprising five sets of 240
\             character numbers, one for each screen strip
\
\ ******************************************************************************

 ORG &7C00              \ Set the assembly address to &7C00

.screenStrip4

 SKIP 40 * 5            \ Character numbers for screen strip 4

.screenStrip3

 SKIP 40 * 5            \ Character numbers for screen strip 3

.screenStrip2

 SKIP 40 * 5            \ Character numbers for screen strip 2

.screenStrip1

 SKIP 40 * 5            \ Character numbers for screen strip 1

.screenStrip0

 SKIP 40 * 5            \ Character numbers for screen strip 0

.panUpStartChar

 SKIP 1                 \ The character number to use as the new starting point
                        \ in the next call to the ScrollCharacters routine, for
                        \ when we are panning up

