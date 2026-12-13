\ ******************************************************************************
\
\       Name: Tile corner angles
\       Type: Workspace
\    Address: &BC00 to &CBFF
\   Category: Workspaces
\    Summary: Cache tables for storing tile corner angles to save having to
\             calculate them on the fly (see CacheTileAngles and SetTileAngles)
\
\ ******************************************************************************

 ORG &BC00              \ Set the assembly address to &BC00

.angle1Lo

 SKIP 1024              \ Cache for the low byte of angle1(Hi Lo)

.angle1Hi

 SKIP 1024              \ Cache for the high byte of angle1(Hi Lo)

.angle2Lo

 SKIP 1024              \ Cache for the low byte of angle2(Hi Lo)

.angle2Hi

 SKIP 1024              \ Cache for the high byte of angle2(Hi Lo)

