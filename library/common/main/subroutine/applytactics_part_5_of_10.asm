\ ******************************************************************************
\
\       Name: ApplyTactics (Part 5 of 10)
\       Type: Subroutine
\   Category: Gameplay
\    Summary: Look for a suitable robot to drain of energy, or look for a
\             drainable tree or boulder if there are no suitable robots
\  Deep dive: Enemy timers and state variables
\             Enemy tactics
\
\ ******************************************************************************

.tact9

 LDA enemyDrainTimer,X  \ If enemyDrainTimer for the enemy is zero then the
 BEQ tact11             \ timer is disabled, so jump to tact11 to skip the
                        \ following

 LDY enemyTarget,X      \ Set Y to the object number in enemyTarget, so when we
                        \ refer to object #Y, it's the enemy's target object
                        \
                        \ If this hasn't been set to a valid object number yet
                        \ then the call to CheckEnemyGaze will simply say the
                        \ object is not visible

 LDA #0                 \ Call CheckEnemyGaze to check the gaze of the enemy
 JSR CheckEnemyGaze     \ towards object #Y, returning the following if the
                        \ the object is a robot (an object of type 0):
                        \
                        \   * targetVisibility = bit 7 set if the object's tile
                        \     is visible, bit 6 set if the object is visible

 LDA targetVisibility   \ If the target is not a robot, or the target is a robot
 BEQ tact10             \ but the enemy can't see it, then jump to tact10 to
                        \ keep applying tactics

 JMP tact19             \ Otherwise the target is a robot and the enemy can see
                        \ at least some of it, so jump to part 8 with the target
                        \ object number in Y to try draining energy from the
                        \ robot

.tact10

 STA enemyDrainTimer,X  \ Set enemyDrainTimer = 0 to disable the drain timer for
                        \ the enemy

.tact11

                        \ We now loop through every object on the landscape,
                        \ looking for a robot that the enemy can drain of energy
                        \ (in other words, a robot whose tile the enemy can see)
                        \
                        \ If the robot turns out to be the player object, then
                        \ we also check whether the object is partially obscured

 LDA #%10000000         \ Set bit 7 of playerTileObscured, so by default the
 STA playerTileObscured \ the player object can't be seen at all (though we will
                        \ change this in the following loop if the enemy can see
                        \ the partially obscured player object)

 LDY #63                \ Set a counter in Y to work through the object numbers

.tact12

 LDA #0                 \ Call CheckEnemyGaze to check the gaze of the enemy
 JSR CheckEnemyGaze     \ towards object #Y, returning the following if the
                        \ the object is a robot (an object of type 0):
                        \
                        \   * targetVisibility = bit 7 set if the object's tile
                        \     is visible, bit 6 set if the object is visible
                        \
                        \   * treeVisibility = bit 7 set if there is a tree in
                        \     the way of the robot's tile, bit 6 set if there is
                        \     a tree in the way of the robot

 LDA treeVisibility     \ If bit 6 of treeVisibility is set then there is a tree
 AND #%01000000         \ in the way between the enemy and the robot, so jump to
 BNE tact13             \ tact13 to move on to the next object

 LDA targetVisibility   \ If targetVisibility is zero then both bits 6 and 7 are
 BEQ tact13             \ clear, so the enemy can't see the robot or the tile
                        \ it's on, so jump to tact13 to move on to the next
                        \ object

 BMI tact19             \ If bit 7 of targetVisibility is set then the enemy can
                        \ see the robot's tile, so jump to part 8 with the
                        \ robot's object number in Y to try draining energy from
                        \ the robot

 CPY playerObject       \ If the robot is not the player object then jump to
 BNE tact13             \ tact13 to move on to the next object

 STY playerTileObscured \ The robot is the player object and we know that bit 6
                        \ of targetVisibility must be set (as targetVisibility
                        \ is non-zero and bit 7 is clear), so this means the
                        \ enemy can see the player but it can't see the tile
                        \ that the player is on
                        \
                        \ So set playerTileObscured to the object number of the
                        \ player, so we can process this fact after we have
                        \ finished looping through the object (assuming the
                        \ enemy doesn't first get distracted by a different
                        \ robot whose tile it can see, which will take
                        \ precedence)

.tact13

 DEY                    \ Decrement the counter in Y to move on to the next
                        \ object number

 BPL tact12             \ Loop back to tact12 to check the next object number

                        \ If we get here then we have checked all 64 object
                        \ numbers and none of them are suitable robots for the
                        \ enemy to drain, so now we check whether any of them
                        \ are the partially obscured player object

 LDY playerTileObscured \ If bit 7 of playerTileObscured is set then we didn't
 BMI tact14             \ change it to the number of the player object in the
                        \ above loop, so we didn't find a partially obscured
                        \ player object so jump to tact14 to look for trees
                        \ and boulders for the enemy to drain instead

                        \ If we get here then the enemy can see the player
                        \ but it can't see the tile that the player is on, and
                        \ the player object number is in Y

 TYA                    \ If the value of enemyFailTarget for this enemy matches
 CMP enemyFailTarget,X  \ the player object number, then this enemy already
 BEQ tact14             \ tried scanning for a tree to turn into a meanie to
                        \ attack the player and they failed to find one, so jump
                        \ to tact14 to look for trees and boulders for the enemy
                        \ to drain instead

 JSR ResetMeanieScan    \ Reset the data stored for any meanie scans that the
                        \ enemy has tried in the past, so the enemy can start
                        \ looking for potential meanies with a clean slate

 LDA #%01000000         \ Set targetVisibility to record that the enemy can see
 STA targetVisibility   \ the player object (bit 6 set) but it can't see the
                        \ tile the player is on (bit 7 clear), so we store this
                        \ in the enemy's data when we jump to part 8

 BNE tact19             \ Jump to part 8 with the target object number in Y to
                        \ try draining energy from the target object (this BNE
                        \ is effectively a JMP as A is never zero)

.tact14

 LDA #0                 \ Set enemyDrainTimer = 0 to disable the drain timer for
 STA enemyDrainTimer,X  \ the enemy

 JSR FindObjectToDrain  \ Find a suitable target object for the enemy to drain
                        \ (i.e. a tree that is stacked on top of another object,
                        \ or a boulder, which is exposed to the enemy and on a
                        \ tile that can be seen by the enemy)
                        \
                        \ If successful, the object number is in targetObject
                        \ and the C flag is clear, otherwise the C flag is set

 BCS tact16             \ If FindObjectToDrain set the C flag, then no suitable
                        \ object was found for the enemy to drain, so jump to
                        \ part 7 to keep applying tactics

