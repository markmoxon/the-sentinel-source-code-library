\ ******************************************************************************
\
\       Name: vicCharacterSet
\       Type: Variable
\   Category: Graphics
\    Summary: VIC-II values for setting the address of character memory to use a
\             specific character set (characterSet0 to characterSet4)
\
\ ******************************************************************************

.vicCharacterSet

 EQUB %11111000         \ To switch to character set 0, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %100, so set the address of character
                        \     memory to offset &2000 to &27FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &6000 to &67FF, i.e. characterSet0)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110110         \ To switch to character set 1, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %011, so set the address of character
                        \     memory to offset &1800 to &1FFF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &5800 to &5FFF, i.e. characterSet1)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110100         \ To switch to character set 2, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %010, so set the address of character
                        \     memory to offset &1000 to &17FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &5000 to &57FF, i.e. characterSet2)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110010         \ To switch to character set 3, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %001, so set the address of character
                        \     memory to offset &0800 to &0FFF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4800 to &4FFF, i.e. characterSet4)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

 EQUB %11110000         \ To switch to character set 4, set VIC register &18 as
                        \ follows:
                        \
                        \   * Bits 1-3 = %000, so set the address of character
                        \     memory to offset &0000 to &07FF within the VIC-II
                        \     bank at &4000 (so the screen's character memory is
                        \     at &4000 to &47FF, i.e. characterSet5)
                        \
                        \   * Bits 4-7 = %1111, so set the address of screen
                        \     memory to offset &3C00 to &3FFF within the VIC-II
                        \     bank at &4000 (so screen memory is at &7C00 to
                        \     &7FFF)

