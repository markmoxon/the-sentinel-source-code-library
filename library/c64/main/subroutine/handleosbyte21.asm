\ ******************************************************************************
\
\       Name: HandleOSBYTE21
\       Type: Subroutine
\   Category: Sound
\    Summary: Implement OSBYTE 21, which flushes a specific sound buffer
\
\ ------------------------------------------------------------------------------
\
\ Arguments:
\
\   X                   The number of the sound buffer to flush:
\
\                         * 0 = sound channel 0 buffer
\
\                         * 1 = sound channel 1 buffer
\
\                         * 2 = sound channel 2 buffer
\
\ ******************************************************************************

.HandleOSBYTE21

 LDY voiceOffset,X      \ Set Y to the offset from SID+&00 of the registers for
                        \ voice X

 LDA #128               \ ???
 STA L8E96,X

 STA L8E86,X            \ ???

 LDA #0                 \ Set SID register &06 for voice X to zero, which sets
 STA SID+&06,Y          \ the release length and sustain volume for the voice
                        \ as follows:
                        \
                        \   * Bits 0-3 = release length = 0
                        \
                        \   * Bits 4-7 = sustain volume = 0

 STA SID+&04,Y          \ Zero SID register &04 (the voice control register for
                        \ voice X), to reset the voice control as follows:
                        \
                        \   * Bit 0: 0 = voice off, release cycle
                        \
                        \   * Bit 1 clear = synchronization disabled
                        \
                        \   * Bit 2 clear = ring modulation disabled
                        \
                        \   * Bit 3 clear = enable voice
                        \
                        \   * Bit 4 clear = triangle waveform disabled
                        \
                        \   * Bit 5 clear = saw waveform disabled
                        \
                        \   * Bit 6 clear = square waveform disabled
                        \
                        \   * Bit 7 clear = noise waveform disabled


 RTS                    \ Return from the subroutine

