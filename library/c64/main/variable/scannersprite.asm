\ ******************************************************************************
\
\       Name: scannerSprite
\       Type: Variable
\   Category: Scanner/energy row
\    Summary: The address of the bytes in the top row of each of the three
\             scanner sprites
\
\ ******************************************************************************

.scannerSprite

 EQUB &C1               \ Sprite address SPRITES + &C1 when scannerBlock = 1
 EQUB &C0               \ Sprite address SPRITES + &C0 when scannerBlock = 2

 EQUB &82               \ Sprite address SPRITES + &82 when scannerBlock = 3
 EQUB &81               \ Sprite address SPRITES + &81 when scannerBlock = 4
 EQUB &80               \ Sprite address SPRITES + &80 when scannerBlock = 5

 EQUB &42               \ Sprite address SPRITES + &42 when scannerBlock = 6
 EQUB &41               \ Sprite address SPRITES + &41 when scannerBlock = 7
 EQUB &40               \ Sprite address SPRITES + &40 when scannerBlock = 8

