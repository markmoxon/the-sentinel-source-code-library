\ ******************************************************************************
\
\       Name: Scanner static
\       Type: Workspace
\    Address: &0200 to &02FF
\   Category: Workspaces
\    Summary: Random numbers to use when generating static in the scanner
\
\ ******************************************************************************

 ORG &0200              \ Set the assembly address to &0200

.randomStatic

 SKIP 256               \ This gets filled with random numbers in the Entry
                        \ routine

