\ ******************************************************************************
\
\       Name: volumeLevel
\       Type: Variable
\   Category: Sound
\    Summary: The volume level, which can be changed by pressing "7" and "8"
\
\ ******************************************************************************

.volumeLevel

IF _BBC_VERSION

 EQUB 88

ELIF _C64_VERSION

 EQUB 120

ENDIF

