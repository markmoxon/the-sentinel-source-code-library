\ ******************************************************************************
\
\       Name: envelopeVolumes
\       Type: Variable
\   Category: Sound
\    Summary: A table of offsets into the envelope data for bytes that control
\             the volume of each envelope, so we can change their volume levels
\
\ ******************************************************************************

.envelopeVolumes

 EQUB 5 * 14 + 9        \ Offset for parameter #9 of envelope 5
                        \
                        \ AD (change of amplitude per step during decay phase)

 EQUB 0 * 14 + 12       \ Offset for parameter #12 of envelope 0
                        \
                        \ ALA (target amplitude level at end of attack phase)

 EQUB 0 * 14 + 13       \ Offset for parameter #13 of envelope 0
                        \
                        \ ALD (target amplitude level at end of decay phase)

 EQUB 1 * 14 + 12       \ Offset for parameter #12 of envelope 1
                        \
                        \ ALA (target amplitude level at end of attack phase)

 EQUB 1 * 14 + 13       \ Offset for parameter #13 of envelope 1
                        \
                        \ ALD (target amplitude level at end of decay phase)

 EQUB 2 * 14 + 8        \ Offset for parameter #8 of envelope 2
                        \
                        \ AA (change of amplitude per step during attack phase)

 EQUB 2 * 14 + 12       \ Offset for parameter #12 of envelope 2
                        \
                        \ ALA (target amplitude level at end of attack phase)

 EQUB 3 * 14 + 12       \ Offset for parameter #12 of envelope 3
                        \
                        \ ALA (target amplitude level at end of attack phase)

 EQUB 4 * 14 + 8        \ Offset for parameter #8 of envelope 5
                        \
                        \ AA (change of amplitude per step during attack phase)

 EQUB 4 * 14 + 12       \ Offset for parameter #12 of envelope 4
                        \
                        \ ALA (target amplitude level at end of attack phase)

 EQUB 5 * 14 + 8        \ Offset for parameter #8 of envelope 5
                        \
                        \ AA (change of amplitude per step during attack phase)

 EQUB 5 * 14 + 12       \ Offset for parameter #12 of envelope 5
                        \
                        \ ALA (target amplitude level at end of attack phase)

