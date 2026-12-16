\ ******************************************************************************
\
\       Name: screenStripAddr
\       Type: Variable
\   Category: Graphics
\    Summary: VIC-II values for setting the addresses of character memory and
\             screen memory for each screen strip
\
\ ******************************************************************************

.screenStripAddr

 EQUB %11111000         \ When drawing screen strip 0, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %100, so set the address of character
                        \     memory to offset &2000 to &27FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &6000 to &67FF, i.e. characterStrip0)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110110         \ When drawing screen strip 1, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %011, so set the address of character
                        \     memory to offset &1800 to &1FFF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &5800 to &5FFF, i.e. characterStrip1)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110100         \ When drawing screen strip 2, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %010, so set the address of character
                        \     memory to offset &1000 to &17FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &5000 to &57FF, i.e. characterStrip2)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110010         \ When drawing screen strip 3, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %001, so set the address of character
                        \     memory to offset &0800 to &0FFF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4800 to &4FFF, i.e. characterStrip4)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110000         \ When drawing screen strip 4, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %000, so set the address of character
                        \     memory to offset &0000 to &07FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4000 to &47FF, i.e. characterStrip5)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

