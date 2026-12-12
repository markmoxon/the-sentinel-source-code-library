\ ******************************************************************************
\
\       Name: Game character memory
\       Type: Workspace
\    Address: &4000 to &67FF
\   Category: Workspaces
\    Summary: Character memory for the game screen, comprising five sets of 256
\             character definitions, one for each 40x5-character screen strip
\
\ ******************************************************************************

 ORG &4000              \ Set the assembly address to &4000

.characterStrip4

 SKIP 256 * 8           \ Character definitions for screen strip 4

.characterStrip3

 SKIP 256 * 8           \ Character definitions for screen strip 3

.characterStrip2

 SKIP 256 * 8           \ Character definitions for screen strip 2

.characterStrip1

 SKIP 256 * 8           \ Character definitions for screen strip 1

.characterStrip0

 SKIP 256 * 8           \ Character definitions for screen strip 0

