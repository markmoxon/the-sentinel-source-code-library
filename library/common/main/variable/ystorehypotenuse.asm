\ ******************************************************************************
\
\       Name: yStoreHypotenuse
\       Type: Variable
\   Category: Maths (Geometry)
\    Summary: Temporary storage for Y so it can be preserved through calls to
\             GetHypotenuse
\
\ ******************************************************************************

.yStoreHypotenuse

IF _BBC_VERSION

 EQUB 65                \ This value is workspace noise left over from the
                        \ assembly process

ELIF _C64_VERSION

 EQUB 0

ENDIF

