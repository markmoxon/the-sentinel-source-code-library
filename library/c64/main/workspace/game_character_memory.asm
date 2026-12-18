\ ******************************************************************************
\
\       Name: Game character memory
\       Type: Workspace
\    Address: &4000 to &67FF
\   Category: Workspaces
\    Summary: Character memory for the game screen, into which the screen bitmap
\             is copied from the screen buffers for the character mode screen
\
\ ******************************************************************************

 ORG &4000              \ Set the assembly address to &4000

.characterSet4

 SKIP 256 * 8           \ Character definitions in character set 4

.characterSet3

 SKIP 256 * 8           \ Character definitions in character set 3

.characterSet2

 SKIP 256 * 8           \ Character definitions in character set 2

.characterSet1

 SKIP 256 * 8           \ Character definitions in character set 1

.characterSet0

 SKIP 256 * 8           \ Character definitions in character set 0

