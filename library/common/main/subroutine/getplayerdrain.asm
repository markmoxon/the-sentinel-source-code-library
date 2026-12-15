\ ******************************************************************************
\
\       Name: GetPlayerDrain
\       Type: Subroutine
\   Category: Gameplay
\    Summary: Calculate whether the player is being scanned by an enemy and
\             whether the enemy can see the player's tile
\  Deep dive: The scanner
\
\ ******************************************************************************

.GetPlayerDrain

 LDY #0                 \ Set Y = 0 to use as the default state of the scanner
                        \ (fill scanner with black)

 STY T                  \ Set T = 0 to store in playerTileIsHidden after the
                        \ loop below, so the default value is that the player
                        \ is not exposed to an enemy scan (though we may change
                        \ this)

 LDX #7                 \ We now loop through all eight enemies, so set an enemy
                        \ counter in X

.pdra1

 LDA objectFlags,X      \ If bit 7 is set for object #Y then this object number
 BMI pdra3              \ is not allocated to an object, so jump to pdra3 to
                        \ move on to the next enemy object

 LDA objectTypes,X      \ Set A to the object type for the enemy in object #X

 CMP #1                 \ If object #X is a sentry (an object of type 1) then
 BEQ pdra2              \ jump to pdra2

 CMP #5                 \ If object #X is not the Sentinel (an object of type
 BNE pdra3              \ 5), then jump to pdra3 to move on to the next enemy
                        \ object

.pdra2

                        \ If we get here then object #X is the Sentinel or a
                        \ sentry

 LDA enemyTarget,X      \ If the enemy's target is not the player, jump to pdra3
 CMP playerObject       \ to move on to the next enemy object
 BNE pdra3

 LDA enemyDrainTimer,X  \ If the drain timer for the enemy is zero, jump to
 BEQ pdra3              \ pdra3 to move on to the next enemy object

                        \ If we get here then the enemy is targeting the player
                        \ and has a non-zero drain timer, so the player is at
                        \ least partially exposed to an enemy who can drain them

 LDY #4                 \ Set Y = 4 to use as the state of the scanner (fill the
                        \ scanner with static in colour 3)

 LDA enemyVisibility,X  \ Set T to the visibility of the enemy's target (the
 STA T                  \ player) to store in playerTileIsHidden after the loop
                        \
                        \ This will either have bit 7 set (target's tile is
                        \ visible) or bit 6 set (target's tile is not visible
                        \ but target object is)

 BMI pdra4              \ If bit 7 of enemyVisibility is set then the enemy can
                        \ see the player's tile, so jump to pdra4 to record this
                        \ fact
                        \
                        \ If bit 7 of enemyVisibility is clear then the enemy
                        \ can see the player object but it can't see the
                        \ player's tile, so we keep looping in case there is
                        \ another target whose tile the enemy can see, as this
                        \ will take precedence over the partially exposed player

.pdra3

 DEX                    \ Decrement the enemy counter in X

 BPL pdra1              \ Loop back until we have checked all eight enemies

.pdra4

 STY scannerUpdate      \ Set scannerUpdate to the value of Y, which will be:
                        \
                        \   * Zero if the player is not exposed to the enemy (so
                        \     the scanner will not be updated)
                        \
                        \   * Non-zero (i.e. 4) if the player is exposed to the
                        \     enemy (so the scanner will then be updated)

 LDA T                  \ Set playerTileIsHidden to the value of T, which will
 STA playerTileIsHidden \ be:
                        \
                        \   * Zero if the player is not exposed to the enemy
                        \
                        \   * 128 (i.e. bit 7 set) if the player's tile is
                        \     exposed to the enemy
                        \
                        \   * 64 (i.e. bit 6 set) if the player is exposed to
                        \     the enemy but the enemy can't see the player's
                        \     tile
                        \
                        \ This value is used in the UpdateScannerNow routine
                        \ to determine whether we show the scanner with a full
                        \ display of static (not 64) or only half (64)

 LDA soundEffect        \ Set A to soundEffect, which determines how the current
                        \ sound is processed by the ProcessSound routine

IF _C64_VERSION

 STA soundEffectStore   \ Store the value of soundEffect in soundEffectStore so
                        \ we can retrieve it below, though this isn't required
                        \ as we don't change the value of A between now and the
                        \ LDA soundEffectStore instruction below

ENDIF

 CPY soundEffect        \ Set the flags on the comparison of the current setting
                        \ of soundEffect and the value of Y

IF _C64_VERSION

 PHP                    \ This instruction has no effect, as the STY instruction
                        \ below does not change the flags (it is unique to the
                        \ Commodore 64 version of the game, so perhaps it is
                        \ left over from code changes made for the Commodore 64
                        \ and was never removed)

ENDIF

 STY soundEffect        \ Set soundEffect to Y, which will be:
                        \
                        \   * Zero if the player is not exposed to the enemy (so
                        \     no sound processing is required)
                        \
                        \   * Non-zero (i.e. 4) if the player is exposed to the
                        \     enemy (so the scanner sound is processed in the
                        \     ProcessSound routine)

IF _C64_VERSION

 PLP                    \ This instruction has no effect, as the STY instruction
                        \ above does not change the flags (it is unique to the
                        \ Commodore 64 version of the game, so perhaps it is
                        \ left over from code changes made for the Commodore 64
                        \ and was never removed)

ENDIF

 BEQ pdra5              \ If the value of soundEffect has not changed, jump to
                        \ pdra5 to return from the subroutine

IF _BBC_VERSION

 LDY #&12               \ Set the first parameter of sound block #2 (channel) to
 STY soundData+16       \ &12, so we make the scanner sound on channel 2 and
                        \ with a flush control of 1 to make the sound instantly

ELIF _C64_VERSION

 LDA soundEffectStore   \ Set A to the value of soundEffect that we stored above

ENDIF

 CMP #3                 \ We set A to soundEffect above, so if soundEffect = 3,
 BEQ pdra5              \ which denotes that we are currently applying the music
                        \ sound effect, jump to pdra5 to return from the
                        \ subroutine to let the music sound finish first

IF _BBC_VERSION

 LDX #6                 \ Otherwise we are not currently applying the music
 JSR FlushBuffer        \ sound effect, so call the FlushBuffer routine with
                        \ X = 6 to flush the sound channel 2 buffer

ELIF _C64_VERSION

 LDX #1                 \ Otherwise we are not currently applying the music
 JSR FlushBuffer        \ sound effect, so call the FlushBuffer routine with
                        \ X = 1 to flush the sound channel 2 buffer ???

ENDIF

.pdra5

 RTS                    \ Return from the subroutine

