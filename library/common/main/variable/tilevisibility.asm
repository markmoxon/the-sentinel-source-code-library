\ ******************************************************************************
\
\       Name: tileVisibility
\       Type: Variable
\   Category: Drawing the landscape
\    Summary: A table for storing the visibility of each tile from the player's
\             point of view, with one bit per tile (1 = visible, 0 = hidden)
\  Deep dive: The drawing tables
\
\ ******************************************************************************

.tileVisibility

IF _BBC_VERSION

 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ These values are workspace
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ noise left over from the
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF    \ assembly process
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF

ELIF _C64_VERSION

 EQUB &B5, &B6, &B7, &B8, &B9, &BA, &BC, &BD    \ These values are workspace
 EQUB &BE, &BF, &C0, &C1, &C2, &C3, &C4, &C5    \ noise left over from the
 EQUB &C6, &C7, &C8, &C9, &CA, &CB, &CC, &CD    \ assembly process
 EQUB &CE, &CF, &CF, &D0, &D1, &D2, &D3, &D4
 EQUB &D5, &D6, &D7, &D7, &D8, &D9, &DA, &DB
 EQUB &DC, &DC, &DD, &DE, &DF, &E0, &E0, &E1
 EQUB &E2, &E3, &E3, &E4, &E5, &E5, &E6, &E7
 EQUB &E7, &E8, &E9, &E9, &EA, &EB, &EB, &EC
 EQUB &ED, &ED, &EE, &EE, &EF, &EF, &F0, &F1
 EQUB &F1, &F2, &F2, &F3, &F3, &F4, &F4, &F5
 EQUB &F5, &F5, &F6, &F6, &F7, &F7, &F8, &F8
 EQUB &F8, &F9, &F9, &F9, &FA, &FA, &FA, &FB
 EQUB &FB, &FB, &FC, &FC, &FC, &FC, &FD, &FD
 EQUB &FD, &FD, &FE, &FE, &FE, &FE, &FE, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF, &FF

ENDIF

