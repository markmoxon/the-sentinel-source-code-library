\ ******************************************************************************
\
\       Name: RemoveSights
\       Type: Subroutine
\   Category: Sights
\    Summary: Remove the sights from the screen
\
\ ******************************************************************************

.RemoveSights

 LDA VIC+&15            \ Clear bit 0 of VIC register &15 to disable sprite 0,
 AND #%11111110         \ which contains the sights, so the sights get removed    
 STA VIC+&15            \ from the screen

 RTS                    \ Return from the subroutine

