\ ******************************************************************************
\
\       Name: Tile corner angles
\       Type: Workspace
\    Address: &BC00 to &CBFF
\   Category: Workspaces
\    Summary: ???
\
\ ******************************************************************************

 ORG &BC00              \ Set the assembly address to &BC00

.cornerAngle1Lo

 SKIP 1024              \ Stores an angleLo value

.cornerAngle1Hi

 SKIP 1024              \ Stores an angleHi value

.cornerAngle2Lo

 SKIP 1024              \ Stores a shifted angleLo value

.cornerAngle2Hi

 SKIP 1024              \ Stores a shifted angleHi value

