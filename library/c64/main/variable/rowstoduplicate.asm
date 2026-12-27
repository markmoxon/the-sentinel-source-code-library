\ ******************************************************************************
\
\       Name: rowsToDuplicate
\       Type: Variable
\   Category: Graphics
\    Summary: A table that identifies which rows within the character sets need
\             duplicating to enable a smooth switch between sets
\
\ ------------------------------------------------------------------------------
\
\ When switching between character sets, we ensure that the switch between sets
\ won't change the contents of the character row where the raster line interrupt
\ fires. We do this by ensuring that the characters in the first character set
\ match those in the second character set for the row where the switching
\ occurs.
\
\ This table maps rows within character memory to a value. A value of zero means
\ that we do not need to duplicate the characters on this row within the
\ character set, while a non-zero means we do need to duplicate the content,
\ with the value giving the offset of the duplicate character from the original.
\
\ The offset is given as a high byte with a low byte of 0, so a value of &08 in
\ the table means the second character is stored at an offset of &0800 from the
\ first.
\
\ ******************************************************************************

.rowsToDuplicate

 EQUB 0                 \ Duplicate the last row of the first character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the second character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the third character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the fourth character set on
 EQUB 0                 \ the screen, with an offset of &0800
 EQUB 0
 EQUB 0
 EQUB &08

 EQUB 0                 \ Duplicate the last row of the fifth character set on
 EQUB 0                 \ the screen, with an offset of &2000
 EQUB 0
 EQUB 0
 EQUB &20

