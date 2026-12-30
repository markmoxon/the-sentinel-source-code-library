\ ******************************************************************************
\
\       Name: enemyYawStep
\       Type: Variable
\   Category: Gameplay
\    Summary: The yaw angle through which each enemy rotates on each scheduled
\             rotation
\  Deep dive: Pitch and yaw angles
\
\ ******************************************************************************

.enemyYawStep

IF _BBC_VERSION

 EQUB &00, &00
 EQUB &00, &00
 EQUB &00, &00
 EQUB &00, &00

ELIF _C64_VERSION

 EQUB &D4, &9D          \ These values are workspace noise left over from the
 EQUB &4C, &0E          \ assembly process
 EQUB &8C, &A8          \
 EQUB &F0, &FA          \ They actually contain part of the BBC Micro BASIC II
                        \ ROM, from address &9D37 to &9D3E

ENDIF

