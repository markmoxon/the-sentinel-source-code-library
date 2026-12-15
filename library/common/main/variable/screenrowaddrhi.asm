\ ******************************************************************************
\
\       Name: screenRowAddrHi
\       Type: Variable
\   Category: Screen buffer
\    Summary: Address lookup table for character rows in screen memory (high
\             byte)
\  Deep dive: The custom screen mode
\             Screen buffers
\
\ ------------------------------------------------------------------------------
\
\ This table contains addresses for each of the 24 character rows in the
\ player's scrolling landscape view in screen memory.
\
IF _BBC_VERSION
\ In its default, unscrolled state, screen memory starts at &7F80, so the
\ address of the first row in the player's scrolling landscape view (i.e. the
\ second row on-screen below the energy icon and scanner row) is &7F80 + 320,
\ or &60C0 (as screen memory wraps around from &8000 back to &6000).
\
\ See the ResetScreenAddress routine for more details.
ELIF _C64_VERSION
\ Screen memory starts at &E000, so the address of the first row in the player's
\ scrolling landscape view (i.e. the second row on-screen below the energy icon
\ and scanner row) is &E000 + 320, or &E140.
ENDIF
\
\ ******************************************************************************

.screenRowAddrHi

IF _BBC_VERSION

 FOR I%, 0, 24

  EQUB HI(&60C0 + (I% * &140))

 NEXT

ELIF _C64_VERSION

 FOR I%, 0, 23

  EQUB HI(&E140 + (I% * &140))

 NEXT

 EQUB HI(&E000)

ENDIF
