; Memory locations
L0001 = &0001
L0003 = &0003
L0004 = &0004
L00C3 = &00C3
L00C4 = &00C4
L00FB = &00FB
L00FC = &00FC
L00FD = &00FD
L00FE = &00FE
L0100 = &0100
L0288 = &0288
L0314 = &0314
L0329 = &0329
L032A = &032A
L032B = &032B
L0330 = &0330
L0331 = &0331
L0801 = &0801
LD011 = &D011
LD020 = &D020
LD021 = &D021
LD800 = &D800
LD900 = &D900
LDA00 = &DA00
LDB00 = &DB00
LFF90 = &FF90
LFFBA = &FFBA
LFFBD = &FFBD
LFFC0 = &FFC0
LFFC9 = &FFC9
LFFCC = &FFCC
LFFD2 = &FFD2
LFFD5 = &FFD5
LFFE4 = &FFE4
osnewl = &FFE7

 ORG &02A5

.pydis_start
 EQUB &A7, 2                                                          ; 02A5: A7 02       ..
.EntryB
 EQUB &0B, 8, 1, 0, &9E                                               ; 02A7: 0B 08 01... ...
 EQUS "2061"                                                          ; 02AC: 32 30 36... 206
 EQUB 0, 0, 0                                                         ; 02B0: 00 00 00    ...

.RelocateLoader
 LDX #&65 ; 'e'                                                       ; 02B3: A2 65       .e
.loop_C02B5
 LDA L0801,X                                                          ; 02B5: BD 01 08    ...
 STA EntryB,X                                                         ; 02B8: 9D A7 02    ...
 DEX                                                                  ; 02BB: CA          .
 BPL loop_C02B5                                                       ; 02BC: 10 F7       ..
 JMP RunGMA                                                           ; 02BE: 4C C4 02    L..

.filename
 EQUS "GM1"                                                           ; 02C1: 47 4D 31    GM1

.RunGMA
 LDA #0                                                               ; 02C4: A9 00       ..
 JSR LFF90                                                            ; 02C6: 20 90 FF     ..
 LDA #2                                                               ; 02C9: A9 02       ..
 LDX #8                                                               ; 02CB: A2 08       ..
 LDY #&FF                                                             ; 02CD: A0 FF       ..
 JSR LFFBA                                                            ; 02CF: 20 BA FF     ..
 LDA #3                                                               ; 02D2: A9 03       ..
 LDX #&C1                                                             ; 02D4: A2 C1       ..
 LDY #2                                                               ; 02D6: A0 02       ..
 JSR LFFBD                                                            ; 02D8: 20 BD FF     ..
 LDX #0                                                               ; 02DB: A2 00       ..
.loop_C02DD
 LDA LD021                                                            ; 02DD: AD 21 D0    .!.
 STA LD800,X                                                          ; 02E0: 9D 00 D8    ...
 STA LD900,X                                                          ; 02E3: 9D 00 D9    ...
 STA LDA00,X                                                          ; 02E6: 9D 00 DA    ...
 STA LDB00,X                                                          ; 02E9: 9D 00 DB    ...
 INX                                                                  ; 02EC: E8          .
 BNE loop_C02DD                                                       ; 02ED: D0 EE       ..
 LDA #0                                                               ; 02EF: A9 00       ..
 JSR LFFD5                                                            ; 02F1: 20 D5 FF     ..
 LDA #&FF                                                             ; 02F4: A9 FF       ..
 STA L0329                                                            ; 02F6: 8D 29 03    .).
 NOP                                                                  ; 02F9: EA          .
 NOP                                                                  ; 02FA: EA          .
 NOP                                                                  ; 02FB: EA          .
 NOP                                                                  ; 02FC: EA          .
 JMP Entry1                                                           ; 02FD: 4C 00 C0    L..

 EQUB &C4, 2, &C4, 2, &C4, 2, &C4, 2, &C4, 2, &C4, 2                  ; 0300: C4 02 C4... ...

 ORG &0CFE

 EQUB 0, &0D                                                          ; 0CFE: 00 0D       ..
.Entry3
 EQUS ";{{"                                                           ; 0D00: 3B 7B 7B    ;{{
 EQUB &FE, &0F, &D2, &7B, &3D, &0F, &EB, &78, &63, &1E, &0E, &11, &1D ; 0D03: FE 0F D2... ...
 EQUB &0F, &EB, &78, &63, &1E, &0E, &11, &1D, &0F, &EB, &78, &63, &1E ; 0D10: 0F EB 78... ..x
 EQUB &0E, &11, &1D, &0F, &EB, &78, &63, &1E, &0E, &11, &1D, &0F, &EB ; 0D1D: 0E 11 1D... ...
 EQUB &78, &63, &1E, &0E, &11, &1D, &0F, &EB, &78, &63, &1E, &0E, &11 ; 0D2A: 78 63 1E... xc.
 EQUB &1D, &0F, &EB, &78, &63, &1E, &0E, &11, &1D, &0F, &EB, &78, &63 ; 0D37: 1D 0F EB... ...
 EQUB &1E, &0E, &11, &1D, &0F, &1B, &7D, &0F, &51, &CB, &77, &BE, &0D ; 0D44: 1E 0E 11... ...
 EQUB &EB, &6E, &AB, &7D, &DF, &0F, &BF, &0C, &EB, &76, &FE, &0E, &DE ; 0D51: EB 6E AB... .n.
 EQUB &0F, &9E, &0C, &FE, &0F, &DE, &0E, &9E, &0D, &43, &5D, &0F, &51 ; 0D5E: 0F 9E 0C... ...
 EQUB &CB, &77, &BE, &0D, &EB, &6E, &AB, &7D, &DF, &0F, &BF, &0C, &EB ; 0D6B: CB 77 BE... .w.
 EQUB &76, &FE, &0E, &DE, &0F, &9E, &0C, &FE, &0F, &DE, &0E, &9E, &0D ; 0D78: 76 FE 0E... v..
 EQUB &43, &5D, &0F, &51, &CB, &77, &BE, &0D, &EB, &6E, &AB, &7D, &DF ; 0D85: 43 5D 0F... C].
 EQUB &0F, &BF, &0C, &EB, &76, &FE, &0E, &DE, &0F, &9E, &0C, &FE, &0F ; 0D92: 0F BF 0C... ...
 EQUB &DE, &0E, &9E, &0D, &43, &73, &BE, &0D, &8B, &1C, &7D, &0F, &51 ; 0D9F: DE 0E 9E... ...
 EQUB &CB, &7F, &BE, &0D, &EB, &78, &9E, &0D, &43, &5D, &0F, &51, &CB ; 0DAC: CB 7F BE... ...
 EQUB &7F, &BE, &0D, &EB, &78, &9E, &0D, &43, &5D, &0F, &51, &CB, &7F ; 0DB9: 7F BE 0D... ...
 EQUB &BE, &0D, &EB, &78, &9E, &0D, &43, &5D, &0F, &51, &CB, &7F, &BE ; 0DC6: BE 0D EB... ...
 EQUB &0D, &EB, &78, &9E, &0D, &43, &5D, &0F, &51, &CB, &7F, &BE, &0D ; 0DD3: 0D EB 78... ..x
 EQUB &EB, &78, &9E, &0D, &43, &5D, &0F, &51, &CB, &7F, &BE, &0D, &EB ; 0DE0: EB 78 9E... .x.
 EQUB &78, &9E, &0D, &43, &1D,   3, &51, &CB, &79, &BE, &0D, &1D,   3 ; 0DED: 78 9E 0D... x..
 EQUB &DE, &0F, &53, &EB, &79, &12, &64, &EB, &67, &D2, &84, &FE,   5 ; 0DFA: DE 0F 53... ..S
 EQUB &D2, &7B, &FE, &F1, &D2, &5B, &FE, &F0, &1B, &D2, &7B, &FE,   3 ; 0E07: D2 7B FE... .{.
 EQUB &1D, &0F, &11, &1D, &0F, &11                                    ; 0E14: 1D 0F 11... ...
 EQUS "r[7"                                                           ; 0E1A: 72 5B 37    r[7
 EQUB &87, &76, &D3, &FE,   5, &C2, &7B, &40, &FE, &F1, &C2, &7A, &47 ; 0E1D: 87 76 D3... .v.
 EQUB &FE, &F0, &5F,   3, &4B, &7E, &0B, &65, &37, &0F, &75, &DE, &F1 ; 0E2A: FE F0 5F... .._
 EQUB &43, &82, &7A, &40, &FE, &0F, &DE, &F0, &82                     ; 0E37: 43 82 7A... C.z
 EQUS "yG_"                                                           ; 0E40: 79 47 5F    yG_
 EQUB 3                                                               ; 0E43: 03          .
 EQUS "+x[rk"                                                         ; 0E44: 2B 78 5B... +x[
 EQUB &FE, &0E, &51, &1D, &0E, &1D, &0F, &DE, &F1, &63,   2, &7A, &40 ; 0E49: FE 0E 51... ..Q
 EQUB &FE, &F1, &DE, &F0,   2, &79, &47, &FE, &F0, &5F,   3, &6B, &76 ; 0E56: FE F1 DE... ...
 EQUB &DE, &F1, &63, &1E, &0F, &FE, &F1, &DE, &F0, &1E, &0E, &FE, &F0 ; 0E63: DE F1 63... ..c
 EQUB &3D, &F0, &1D, &F1, &1B, &F6, &77, &77, &F5                     ; 0E70: 3D F0 1D... =..
 EQUS "@t[Et"                                                         ; 0E79: 40 74 5B... @t[
 EQUB &F6, &28, &77, &DE, &0E, &F6, &2F, &77, &D9, &7A, &FD, &1B, &D9 ; 0E7E: F6 28 77... .(w
 EQUS "{Www+x"                                                        ; 0E8B: 7B 57 77... {Ww
 EQUB &93, &BD, &1B, &B2,   1, &EB, &72, &CB, &4A, &D6, &28, &77, &B2 ; 0E91: 93 BD 1B... ...
 EQUB &8B, &CB, &51, &D2, &D0                                         ; 0E9E: 8B CB 51... ..Q
 EQUS "[xv[xv"                                                        ; 0EA3: 5B 78 76... [xv
 EQUB &FE, &0D                                                        ; 0EA9: FE 0D       ..
 EQUS "[1t"                                                           ; 0EAB: 5B 31 74    [1t
 EQUB &D6                                                             ; 0EAE: D6          .
 EQUS "(wC"                                                           ; 0EAF: 28 77 43    (wC
 EQUB &9E, &0F, &FE, &0F, &D6, &2F, &77, &9E, &0E, &7D, &0F, &51, &E6 ; 0EB2: 9E 0F FE... ...
 EQUB &79, &77, &DE, &0F, &52, &85, &E6                               ; 0EBF: 79 77 DE... yw.
 EQUS "{w7"                                                           ; 0EC6: 7B 77 37    {w7
 EQUB &86, &75, &D2, &7B, &43, &96, &28, &77, &FE, &0F, &D2, &B2, &96 ; 0EC9: 86 75 D2... .u.
 EQUB &2F, &77, &FE, &0E, &FE, &0D                                    ; 0ED6: 2F 77 FE... /w.
 EQUS "[1t}"                                                          ; 0EDC: 5B 31 74... [1t
 EQUB &0F, &5D, &0E, &D2, &7B, &43, &9E, &0F, &52, &85, &E6, &7B, &77 ; 0EE0: 0F 5D 0E... .].
 EQUB &D2, &7B, &9E, &0E, &EB, &7C, &D2, &85, &E6, &7B, &77, &D2, &84 ; 0EED: D2 7B 9E... .{.
 EQUB &E6, &79, &77, &9F, &1B, &8B, &63, &DD, &1B, &D2, &7B, &43, &96 ; 0EFA: E6 79 77... .yw
 EQUB &28, &77, &F6, &28, &77, &D2, &B2, &96, &2F, &77, &F6, &2F, &77 ; 0F07: 28 77 F6... (w.
 EQUB &FE, &0E, &37, &EF, &75, &D6                                    ; 0F14: FE 0E 37... ..7
 EQUS "wwks"                                                          ; 0F1A: 77 77 6B... wwk
 EQUB &D2                                                             ; 0F1E: D2          .
 EQUS "zv{w"                                                          ; 0F1F: 7A 76 7B... zv{
 EQUB &F6, &7B, &77, &D6                                              ; 0F23: F6 7B 77... .{w
 EQUS "wwq6wwks"                                                      ; 0F27: 77 77 71... wwq
 EQUB &D2                                                             ; 0F2F: D2          .
 EQUS "zvzw"                                                          ; 0F30: 7A 76 7A... zvz
 EQUB &F6, &7A, &77, &D5, &40, &74, &1B, &7B, &D2, &7B, &7D, &0F, &51 ; 0F34: F6 7A 77... .zw
 EQUB &7D, &0F, &51, &FE, &0D, &D2, &B2, &FE, &0E                     ; 0F41: 7D 0F 51... }.Q
 EQUS "[~v"                                                           ; 0F4A: 5B 7E 76    [~v
 EQUB &FE, &0C, &DE, &0D                                              ; 0F4D: FE 0C DE... ...
 EQUS "[xv"                                                           ; 0F51: 5B 78 76    [xv
 EQUB &FE, &0E, &DE, &0C, &63, &1E, &0F, &FE, &0F, &EB, &79, &9D, &0E ; 0F54: FE 0E DE... ...
 EQUB &1B, &E3, &33, &D2, &FA, &DB, &84, &5B, &8F, &84, &13, &D3, &9B ; 0F61: 1B E3 33... ..3
 EQUB &84, &1B                                                        ; 0F6E: 84 1B       ..
 EQUS "ky2;"                                                          ; 0F70: 6B 79 32... ky2
 EQUB &FE, &1C, &7D, &0F, &51, &52, 4, &D1, &32, 4, &63, &12          ; 0F74: FE 1C 7D... ..}
 EQUS "zky"                                                           ; 0F80: 7A 6B 79    zky
 EQUB &D2,   4, &D3, &C6, &FB, &D7, &C5, &FB, &D7, &5F, &1C, &4B, &7C ; 0F83: D2 04 D3... ...
 EQUB &0B, &7C, &FE, &F5, &FD, &F4, &1B, &0B, &82, &FE, &F4, &FD, &F5 ; 0F90: 0B 7C FE... .|.
 EQUB &1B, &DE, &10, &6B, &68, &D2, &7B, &43, &9E, &11, &FE, &11, &D2 ; 0F9D: 1B DE 10... ...
 EQUB &7B, &9E, &10, &FE, &10, &DE, &1C, &32, &FB, &FE, &1C, &DE, &13 ; 0FAA: 7B 9E 10... {..
 EQUB &52, &7A, &8B, &7D, &DE, &1C, &32, &FB, &FE, &1C, &DE, &10, &FE ; 0FB7: 52 7A 8B... Rz.
 EQUB &0E, &DE, &13                                                   ; 0FC4: 0E DE 13    ...
 EQUS "[xv"                                                           ; 0FC7: 5B 78 76    [xv
 EQUB &FE, &0C, &DE, &0F, &63, &12, &FB, &FE, &0D, &EB, &79, &9D, &0C ; 0FCA: FE 0C DE... ...
 EQUB &DE, &12                                                        ; 0FD7: DE 12       ..
 EQUS "[xv"                                                           ; 0FD9: 5B 78 76    [xv
 EQUB &FE,   3, &DE, &0F, &63, &1E, &0C, &FE, &0C, &EB, &79, &9D, 3   ; 0FDC: FE 03 DE... ...
 EQUB &DE, &11, &FE, &0E, &DE, &12                                    ; 0FE9: DE 11 FE... ...
 EQUS "[xv"                                                           ; 0FEF: 5B 78 76    [xv
 EQUB &FE, &0E, &DE, &0F, &63, &1E, &0D, &DE, &0E, &1E, &0C, &FE, &0F ; 0FF2: FE 0E DE... ...
 EQUB &EB, &79, &9D,   3, &DE,   3, &5F, &1C, &6B, &76, &FE, &0E, &D2 ; 0FFF: EB 79 9D... .y.
 EQUB &7B, &43, &9E, &0F, &FE, &0F, &D2, &7B, &9E, &0E, &1B, &D9, &84 ; 100C: 7B 43 9E... {C.
 EQUB &E1, &D2                                                        ; 1019: E1 D2       ..
 EQUS "}[8"                                                           ; 101B: 7D 5B 38    }[8
 EQUB &FD                                                             ; 101E: FD          .
 EQUS "[6j"                                                           ; 101F: 5B 36 6A    [6j
 EQUB &D2, &7B, &5B, &F9, &49, &D9                                    ; 1022: D2 7B 5B... .{[
 EQUS "{[l"                                                           ; 1028: 7B 5B 6C    {[l
 EQUB &FD, &D2, &FC, &5B, &38, &FD, &5B, &52, &FD                     ; 102B: FD D2 FC... ...
 EQUS "[6j"                                                           ; 1034: 5B 36 6A    [6j
 EQUB &D9                                                             ; 1037: D9          .
 EQUS "z[l"                                                           ; 1038: 7A 5B 6C    z[l
 EQUB &FD, &D2, &7F, &5B, &AE                                         ; 103B: FD D2 7F... ...
 EQUS "I[,H"                                                          ; 1040: 49 5B 2C... I[,
 EQUB &D7, &8A, &77, &D5, &8B, &77, &5B, &96, &48, &D6, &29, &77, &AB ; 1044: D7 8A 77... ..w
 EQUB &76, &D9, &78, &C6, &F7, &6B, &E6, &8B, &77, &B1, &6B, &8C, &4B ; 1051: 76 D9 78... v.x
 EQUB &76, &D9                                                        ; 105E: 76 D9       v.
 EQUS "y[l"                                                           ; 1060: 79 5B 6C    y[l
 EQUB &FD, &D2, &73, &5B, &AE                                         ; 1063: FD D2 73... ..s
 EQUS "I[,H"                                                          ; 1068: 49 5B 2C... I[,
 EQUB &D2                                                             ; 106C: D2          .
 EQUS "}[8"                                                           ; 106D: 7D 5B 38    }[8
 EQUB &FD, &5B, &B7                                                   ; 1070: FD 5B B7    .[.
 EQUS "Q[6j"                                                          ; 1073: 51 5B 36... Q[6
 EQUB &D2, &7B, &5B, &F9, &49, &D2, &FC, &5B, &38, &FD, &D9           ; 1077: D2 7B 5B... .{[
 EQUS "x[l"                                                           ; 1082: 78 5B 6C    x[l
 EQUB &FD, &5B, &52, &FD                                              ; 1085: FD 5B 52... .[R
 EQUS "7Ok"                                                           ; 1089: 37 4F 6B    7Ok
 EQUB &FC, &28, &7F                                                   ; 108C: FC 28 7F    .(.
 EQUS "}[Mh[|"                                                        ; 108F: 7D 5B 4D... }[M
 EQUB &FD, &D2, &7B, &5B, &E8, &52, &D2, &7B, &DB, &63, &D9           ; 1095: FD D2 7B... ..{
 EQUS "S[jY"                                                          ; 10A0: 53 5B 6A... S[j
 EQUB &D6, &37, &77, &B2, &78, &AB, &70, &D2, &78, &FE, &6E, &5B, &8E ; 10A4: D6 37 77... .7w
 EQUB &E8, &BD, &6E, &AB, &82, &1B, &DF, &73, &DD, &15, &BB, &79, &CB ; 10B1: E8 BD 6E... ..n
 EQUB &3B, &C6, &BB, &72, &63,   2, &44, &E2, &E6, &BB, &72, &D9,   4 ; 10BE: 3B C6 BB... ;..
 EQUB &D2                                                             ; 10CB: D2          .
 EQUS ".[iB"                                                          ; 10CC: 2E 5B 69... .[i
 EQUB &D9, 5, &D2                                                     ; 10D0: D9 05 D2    ...
 EQUS "{[iB["                                                         ; 10D3: 7B 5B 69... {[i
 EQUB &12, &E2                                                        ; 10D8: 12 E2       ..
 EQUS "[^]"                                                           ; 10DA: 5B 5E 5D    [^]
 EQUB &DD, &15, &DF, &73, &CB, &6A, &AB, &72, &C6, &BB, &72, &43, &92 ; 10DD: DD 15 DF... ...
 EQUB &77, &E6, &BB, &72, &D2                                         ; 10EA: 77 E6 BB... w..
 EQUS "k[8"                                                           ; 10EF: 6B 5B 38    k[8
 EQUB &E2, &1B, &C6, &BB, &72, &43, &82, &44, &E2, &E6, &BB, &72, &1B ; 10F2: E2 1B C6... ...
 EQUB &C6, &3B, &7A, &A2, &32, &6A, &8B, &4D, &63,   2, &44, &E2, &E6 ; 10FF: C6 3B 7A... .;z
 EQUB &3B, &7A, &D9, &34, &D2, &2E, &5B, &D6, &43, &D9, &35, &D2, &7B ; 110C: 3B 7A D9... ;z.
 EQUB &5B, &D6                                                        ; 1119: 5B D6       [.
 EQUS "C[("                                                           ; 111B: 43 5B 28    C[(
 EQUB &E2                                                             ; 111E: E2          .
 EQUS "[^]"                                                           ; 111F: 5B 5E 5D    [^]
 EQUB &DD, &70, &DF, &73, &CB, &6D, &BB, &78, &AB, &72, &C6           ; 1122: DD 70 DF... .p.
 EQUS ";zc"                                                           ; 112D: 3B 7A 63    ;zc
 EQUB &12, &73, &E6, &3B, &7A, &D2                                    ; 1130: 12 73 E6... .s.
 EQUS "s[8"                                                           ; 1136: 73 5B 38    s[8
 EQUB &E2, &5B, &15, &E2, &1B, &C6                                    ; 1139: E2 5B 15... .[.
 EQUS ";zC"                                                           ; 113F: 3B 7A 43    ;zC
 EQUB &82, &44, &E2, &E6                                              ; 1142: 82 44 E2... .D.
 EQUS ";z7AjN"                                                        ; 1146: 3B 7A 37... ;z7
 EQUB &B6, &43, &15, &87, &77, &D9, &7B, &D9, &7B, &D2, &7B, &E6, &7B ; 114C: B6 43 15... .C.
 EQUB &72, &E6, &7B, &71, &9B, &79, &EB, &7D, &9B, &BB, &CB, &79, &EE ; 1159: 72 E6 7B... r.{
 EQUB &7B, &9B, &BB, &CB, &78, &E6, &7B, &7A, &9B, &9F, &EB, &79, &D2 ; 1166: 7B 9B BB... {..
 EQUB &FB, &E6, &7B, &77, &93, &9B, &8B, &EB, &A2, &D2, &7B, &5B, &10 ; 1173: FB E6 7B... ..{
 EQUB &E1, &D9, &44, &D2, &84, &E6, &FB, &45, &E6, &BB, &45, &D2, &FB ; 1180: E1 D9 44... ..D
 EQUB &E6, &7B, &7A, &B1, &6B, &8B, &95,   6, &77, &5B, &15, &E2, &D2 ; 118D: E6 7B 7A... .{z
 EQUB &7B, &F6, &6E, &AB, &1B, &D2, &FB, &FE, &72, &D9, &5B, &5B, &19 ; 119A: 7B F6 6E... {.n
 EQUB &74, &AB, &7F, &43, &15, &1F, &77, &D9, &5C, &5B, &19, &74, &AB ; 11A7: 74 AB 7F... t..
 EQUB &64, &D6, &4D, &69, &AB, &64, &D6                               ; 11B4: 64 D6 4D... d.M
 EQUS "$w2"                                                           ; 11BB: 24 77 32    $w2
 EQUB &FB, &F6                                                        ; 11BE: FB F6       ..
 EQUS "$wkr[7h["                                                      ; 11C0: 24 77 6B... $wk
 EQUB &8D, &E2, &37, &AB                                              ; 11C8: 8D E2 37... ..7
 EQUS "j[-"                                                           ; 11CC: 6A 5B 2D    j[-
 EQUB &E1, &D2, &FB, &AB, &79, &D2, &7B, &F6, &4D, &69, &DB, &75, &5B ; 11CF: E1 D2 FB... ...
 EQUB &18                                                             ; 11DC: 18          .
 EQUS "hkj"                                                           ; 11DD: 68 6B 6A    hkj
 EQUB &D2, &10, &F6, &B3, &77, &D6, &92                               ; 11E0: D2 10 F6... ...
 EQUS "wkQ"                                                           ; 11E7: 77 6B 51    wkQ
 EQUB &D2, &3B, &F6, &2A, &77, &AB, &50, &D5                          ; 11EA: D2 3B F6... .;.
 EQUS "$wkpu"                                                         ; 11F2: 24 77 6B... $wk
 EQUB &B3, &77, &CB, &5A, &5B, 9, &E2                                 ; 11F7: B3 77 CB... .w.
 EQUS "7vi"                                                           ; 11FE: 37 76 69    7vi
 EQUB &D6, &93                                                        ; 1201: D6 93       ..
 EQUS "wk~"                                                           ; 1203: 77 6B 7E    wk~
 EQUB &D6, &91                                                        ; 1206: D6 91       ..
 EQUS "wKj"                                                           ; 1208: 77 4B 6A    wKj
 EQUB &FE, &72, &DE                                                   ; 120B: FE 72 DE    .r.
 EQUS "rKp"                                                           ; 120E: 72 4B 70    rKp
 EQUB &F6, &66, &77, &D2, &FB, &F6, &9F, &77, &F6, &65, &77, &D6, &9F ; 1211: F6 66 77... .fw
 EQUB &77, &F6, &A7, &77, &1B,   3, &DB, &78, &5B, &18, &68, &D6, &66 ; 121E: 77 F6 A7... w..
 EQUB &77, &B6, &93, &77, &8B, &78, &B6, &91, &77, &23, &1B, &7B, &7B ; 122B: 77 B6 93... w..
 EQUB &FE, &7D, &D2, &7B, &FE, &6E, &BD, &6E, &AB, &73, &9D, &7D, &DE ; 1238: FE 7D D2... .}.
 EQUB &7D, &B2, &77, &CB, &5D, &5B,   9, &69, &FE, &5F, &5B,   9, &69 ; 1245: 7D B2 77... }.w
 EQUB &FE, &5D, &5B, &D3, &50, &CA, &25, &B2, &BB, &CB, &9A, &52, &74 ; 1252: FE 5D 5B... .][
 EQUB &AB, &A6, &CA                                                   ; 125F: AB A6 CA    ...
 EQUS "%1111"                                                         ; 1262: 25 31 31... %11
 EQUB &BE, &7D, &CB, &A8                                              ; 1267: BE 7D CB... .}.
 EQUS "[mdc"                                                          ; 126B: 5B 6D 64... [md
 EQUB &1B, &43, &1B, &5B, &B1                                         ; 126F: 1B 43 1B... .C.
 EQUS "JRd"                                                           ; 1274: 4A 52 64    JRd
 EQUB &B2, &64, &CB, &8C, &1B, &D2, &7B, &F6, &9F, &77, &F6, &2A, &77 ; 1277: B2 64 CB... .d.
 EQUB &D2, &79, &F6, &70, &68, &D6, &9F                               ; 1284: D2 79 F6... .y.
 EQUS "wKG5dw"                                                        ; 128B: 77 4B 47... wKG
 EQUB &D6, &A7                                                        ; 1291: D6 A7       ..
 EQUS "wkr[Xi"                                                        ; 1293: 77 6B 72... wkr
 EQUB &AB, &7F, &43, &15                                              ; 1299: AB 7F 43... ..C
 EQUS "dw["                                                           ; 129D: 64 77 5B    dw[
 EQUB &CE, &6D, &D6, &35, &77, &8B, &71, &D2, &65, &5B, &CA, &FC      ; 12A0: CE 6D D6... .m.
 EQUS "[oiC"                                                          ; 12AC: 5B 6F 69... [oi
 EQUB &1B, &75, &18, &77, &CB, &8D, &57, &1F, &77, &4B, &8A           ; 12B0: 1B 75 18... .u.
 EQUS "[db["                                                          ; 12BB: 5B 64 62... [db
 EQUB &C1                                                             ; 12BF: C1          .
 EQUS "O[WN["                                                         ; 12C0: 4F 5B 57... O[W
 EQUB 6, &4F, &37, &F2, &69, &DE                                      ; 12C5: 06 4F 37... .O7
 EQUS "rKyc"                                                          ; 12CB: 72 4B 79... rKy
 EQUB &1B, &D6, &92                                                   ; 12CF: 1B D6 92    ...
 EQUS "wKH"                                                           ; 12D2: 77 4B 48    wKH
 EQUB &B2, &59, &CB                                                   ; 12D5: B2 59 CB    .Y.
 EQUS "~W$wkQ"                                                        ; 12D8: 7E 57 24... ~W$
 EQUB &F6, &1A, &77, &35, &9E                                         ; 12DE: F6 1A 77... ..w
 EQUS "w[^N[c`"                                                       ; 12E3: 77 5B 5E... w[^
 EQUB &CB, &6D, &D2, &79, &5B, &0B, &4F, &D2, &BB, &F6, &16           ; 12EA: CB 6D D2... .m.
 EQUS "w5ew["                                                         ; 12F5: 77 35 65... w5e
 EQUB &E4                                                             ; 12FA: E4          .
 EQUS "d[^N[s"                                                        ; 12FB: 64 5B 5E... d[^
 EQUB &EE, &75, &18, &77, &EB, &7A, &1B, &37, 7, &69, &7B, &D6        ; 1301: EE 75 18... .u.
 EQUS "Nhc"                                                           ; 130D: 4E 68 63    Nhc
 EQUB &12, &B6, &F6, &4E, &68, &EB, &62, &D6, &2B, &77, &AB, &6E, &D9 ; 1310: 12 B6 F6... ...
 EQUB &6C, &C6, &5B, &77, &B2, &79, &EB, &78, &A5, &5B, &77, &B1, &6B ; 131D: 6C C6 5B... l.[
 EQUB &88, &D2, &79, &F6, &2B, &77, &1B, &B5, &2B, &77, &1B, &7B,   3 ; 132A: 88 D2 79... ..y
 EQUB &D2, &3B, &F6, &B9, &77, &D2, &9A, &F6, &B8, &77, &D2, &7B, &FE ; 1337: D2 3B F6... .;.
 EQUB &EF, &FE, &EE, &5B, &BD, &E1, &23, &1B, &D6, &6B, &AB, &52, &85 ; 1344: EF FE EE... ...
 EQUB &F6, &6B, &AB, &D2, &2B, &F6, &BD, &77, &FE, &E0, &D2, &24, &F6 ; 1351: F6 6B AB... .k.
 EQUB &BC, &77, &FE, &E7, &1B, &D9, &78, &D2, &FB, &E6, &93, &77, &B1 ; 135E: BC 77 FE... .w.
 EQUB &6B, &81, &C5, &F6, &68, &5B, &19, &74, &AB, &75, &C2, &E7      ; 136B: 6B 81 C5... k..
 EQUS "hRx"                                                           ; 1377: 68 52 78    hRx
 EQUB &D1, &C2, &E7                                                   ; 137A: D1 C2 E7    ...
 EQUS "h11"                                                           ; 137D: 68 31 31    h11
 EQUB &E6, &93, &77, &F3, &6B, &9C, &D6, &93, &77, &56, &91, &77, &1B ; 1380: E6 93 77... ..w
 EQUS "RinFjLqIXPx`kCH"                                               ; 138D: 52 69 6E... Rin
 EQUB &7F                                                             ; 139C: 7F          .
 EQUS "{qu"                                                           ; 139D: 7B 71 75    {qu
 EQUB &FA, &FE                                                        ; 13A0: FA FE       ..
 EQUS "zrv"                                                           ; 13A2: 7A 72 76    zrv
 EQUB &F2                                                             ; 13A5: F2          .
 EQUS "x|pt"                                                          ; 13A6: 78 7C 70... x|p
 EQUB &F6, &F6, &67, &77, &F5, &37, &77, &F1, &D9                     ; 13AA: F6 F6 67... ..g
 EQUS "y2x"                                                           ; 13B3: 79 32 78    y2x
 EQUB &F6, &EC, &D1, &8B, &7A, &93, &F5, &D9, &D1, &F7, &64, &6F, &C2 ; 13B6: F6 EC D1... ...
 EQUB &68, &6F, &F6, &2B, &72, &C2, &6E, &6F, &F6, &2B, &7A, &C2, &6C ; 13C3: 68 6F F6... ho.
 EQUB &6F, &F6, &6B, &72, &C2, &60, &6F, &F6, &EB, &72, &C2, &66, &6F ; 13D0: 6F F6 6B... o.k
 EQUB &F6, &AB, &72, &C2                                              ; 13DD: F6 AB 72... ..r
 EQUS "bo3["                                                          ; 13E1: 62 6F 33... bo3
 EQUB &EB, &6B, &D6                                                   ; 13E5: EB 6B D6    .k.
 EQUS "gwKx["                                                         ; 13E8: 67 77 4B... gwK
 EQUB 5, &F3, &13, &F6, 3, &77, &D9, &6B, &FD, &15                    ; 13ED: 05 F3 13... ...
 EQUS "[^]"                                                           ; 13F7: 5B 5E 5D    [^]
 EQUB &D6, &64, &6F, &AB, &70, &D9, 4, &F5, &64, &6F, &E6, &FB, &45   ; 13FA: D6 64 6F... .do
 EQUB &B1, &6B, &81, &D2, &7B, &F6, 3, &77, &F6, &37, &77, &1B, &5A   ; 1407: B1 6B 81... .k.
 EQUB &30, &91, &A2                                                   ; 1414: 30 91 A2    0..
 EQUS "t{{"                                                           ; 1417: 74 7B 7B    t{{
 EQUB &94, &B9, &C4                                                   ; 141A: 94 B9 C4    ...
 EQUS "{iz"                                                           ; 141D: 7B 69 7A    {iz
 EQUB &D6, &29, &77, &AB, &7F, &D2, &7A, &AB                          ; 1420: D6 29 77... .)w
 EQUS "p[]O"                                                          ; 1428: 70 5B 5D... p[]
 EQUB &B6, &7C, &77, &EB, &78, &D6, &7C, &77, &F6, &14, &77, &5B, &80 ; 142C: B6 7C 77... .|w
 EQUB &6F, &D6, &14, &77, &43, &92                                    ; 1439: 6F D6 14... o..
 EQUS "zR|"                                                           ; 143F: 7A 52 7C    zR|
 EQUB &D1, &C6, &AF, &6F, &F6, &DB, &FD, &C6, &88, &6F, &F6, &E4, &FD ; 1442: D1 C6 AF... ...
 EQUB &1B, &D2                                                        ; 144F: 1B D2       ..
 EQUS "{[fZ"                                                          ; 1451: 7B 5B 66... {[f
 EQUB &FD, &70, &D2, &71, &F6, &71, &77, &D6, &29, &77, &AB, &75, &D2 ; 1455: FD 70 D2... .p.
 EQUB &73, &FE, &5F, &D2, &6A, &FE                                    ; 1462: 73 FE 5F... s._
 EQUS "][md7"                                                         ; 1468: 5D 5B 6D... ][m
 EQUB 6, &6F, &D6, &7D, &77, &B2, &7D, &EB, &79, &D2                  ; 146D: 06 6F D6... .o.
 EQUS "}[Ci"                                                          ; 1477: 7D 5B 43... }[C
 EQUB &CB, &89, &D2, &4B, &43, &96, &14, &77, &96, &14, &77, &96, &14 ; 147B: CB 89 D2... ...
 EQUB &77, &FE, &0E                                                   ; 1488: 77 FE 0E    w..
 EQUS "[*Oc"                                                          ; 148B: 5B 2A 4F... [*O
 EQUB &12, &71, &BE, &0E, &EB, &79, &DE, &0E, &FE, &65, &D2           ; 148F: 12 71 BE... .q.
 EQUS "y[fZ"                                                          ; 149A: 79 5B 66... y[f
 EQUB &D6                                                             ; 149E: D6          .
 EQUS "}w[Ci"                                                         ; 149F: 7D 77 5B... }w[
 EQUB &CB, &7F, &BD, &65, &AB, &94, &D9, &D1, &C7, &D0, &70, &57, &0A ; 14A4: CB 7F BD... ...
 EQUS "wky"                                                           ; 14B1: 77 6B 79    wky
 EQUB &D9, &DE, &5B, &E1, &48, &43, &86, &14, &77, &8B                ; 14B4: D9 DE 5B... ..[
 EQUS "zcU"                                                           ; 14BE: 7A 63 55    zcU
 EQUB &1E, &77, &63, &16, &7B, &7A, &E2, &7B, &44, &B3, &B1, &4B, &93 ; 14C1: 1E 77 63... .wc
 EQUB &75, &0A, &77, &EB, &72, &1B                                    ; 14CE: 75 0A 77... u.w
 EQUS "~y|xyxy|"                                                      ; 14D4: 7E 79 7C... ~y|
 EQUB &D6, &1E                                                        ; 14DC: D6 1E       ..
 EQUS "wRe"                                                           ; 14DE: 77 52 65    wRe
 EQUB &B2, &65, &AB, &95, &13, &13, &63, &D6, &7B, &7A, &12, &CD, &33 ; 14E1: B2 65 AB... .e.
 EQUB &63, &12, &4C, &33, &1B                                         ; 14EE: 63 12 4C... c.L
 EQUS "z|xyz|xy["                                                     ; 14F3: 7A 7C 78... z|x
 EQUB &B7, &6E, &D9, &7B, &FD, &15, &D2, &7A, &E6                     ; 14FC: B7 6E D9... .n.
 EQUS ";q["                                                           ; 1505: 3B 71 5B    ;q[
 EQUB &E6, &6E, &EB, &74, &DE, &7D, &43, &92, &6B, &FE, &7D, &AB, &89 ; 1508: E6 6E EB... .n.
 EQUB &F5, &14, &77, &37, &E9, &6E, &5B, &B1                          ; 1515: F5 14 77... ..w
 EQUS "J^\"                                                           ; 151D: 4A 5E 5C    J^\
 EQUB &BE, &0F, &CB, &8C, &D3, &C5, &3B, &D6, &D2, &7B, &E6, &7C, &D5 ; 1520: BE 0F CB... ...
 EQUB &E6, &73, &D5, &E6, &72, &D5, &E6, &74, &D5, &E6, &6B, &D5, &E6 ; 152D: E6 73 D5... .s.
 EQUB &6A, &D5, &E6, &6C, &D5, &E6, &63, &D5, &E6, &62, &D5, &C6, &1B ; 153A: 6A D5 E6... j..
 EQUB &D5, &FE, &5F, &C6, &DB, &D5, &FE, &5D, &DD, &15, &AB, &67, &F6 ; 1547: D5 FE 5F... .._
 EQUB &61, &77, &DE, &5F, &F6, &62, &77, &D2, &7E, &F6, &3B, &71, &D2 ; 1554: 61 77 DE... aw.
 EQUS "}[fZ[md"                                                       ; 1561: 7D 5B 66... }[f
 EQUB &D2, &7B, &E6, &BB, &72, &DD, &15                               ; 1568: D2 7B E6... .{.
 EQUS "[md["                                                          ; 156F: 5B 6D 64... [md
 EQUB 8, &62, &5B, &B1                                                ; 1573: 08 62 5B... .b[
 EQUS "J1RDr~"                                                        ; 1577: 4A 31 52... J1R
 EQUB &E6, &4B, &77, &D2, &6F, &EB, &79, &D2, &97, &E6, &4C, &E6, &93 ; 157D: E6 4B 77... .Kw
 EQUB &97, &14, &77, &CB                                              ; 158A: 97 14 77... ..w
 EQUS "x7{n"                                                          ; 158E: 78 37 7B... x7{
 EQUB &DE                                                             ; 1592: DE          .
 EQUS "}1111"                                                         ; 1593: 7D 31 31... }11
 EQUB &F6                                                             ; 1598: F6          .
 EQUS "}wc"                                                           ; 1599: 7D 77 63    }wc
 EQUB &1B, &D9, &44, &DB, &7B, &C6, &6B, &D5, &BE, &7D, &AB, &7E, &F1 ; 159C: 1B D9 44... ..D
 EQUB &E2, &3B, &D6, &B3, &B1, &6B, &8A, &E3, &8B, &74, &FE, &0F, &DB ; 15A9: E2 3B D6... .;.
 EQUB &84, &71, &B3, &EB, &87, &C2, &BF, &6E, &FE, &5C, &63, &1B, &43 ; 15B6: 84 71 B3... .q.
 EQUB &1B, &84,   4                                                   ; 15C3: 1B 84 04    ...
 EQUS "Ddt|xz"                                                        ; 15C6: 44 64 74... Ddt
 EQUB &D9, &7B, &FD, &7D, &F1                                         ; 15CC: D9 7B FD... .{.
 EQUS "R|qq"                                                          ; 15D1: 52 7C 71... R|q
 EQUB &FE, &63, &F1                                                   ; 15D5: FE 63 F1    .c.
 EQUS "RC1"                                                           ; 15D8: 52 43 31    RC1
 EQUB &FE, &61, &D2, &7B, &E6, &6B, &D5, &D2, &7F, &FE, &77, &DE, &61 ; 15DB: FE 61 D2... .a.
 EQUB &FE, &5D, &B2, &67, &EB, &79, &BD, &77, &D2, &7F, &FE, &76, &DE ; 15E8: FE 5D B2... .].
 EQUB &63, &FE, &5F, &B2, &67, &EB, &79, &BD, &76, &5B, &D3, &50, &CA ; 15F5: 63 FE 5F... c._
 EQUS "%Rt"                                                           ; 1602: 25 52 74    %Rt
 EQUB &AB, &67, &CA, &25, &52, &8B, &A6, &6B, &D5, &EB, &68, &E6, &6B ; 1605: AB 67 CA... .g.
 EQUB &D5, &BE, &7D, &EB, &79, &FE, &7D, &DE, &5F, &E6, &1B, &D5, &DE ; 1612: D5 BE 7D... ..}
 EQUB &5D, &E6, &DB, &D5, &9D, &5F, &BD, &76, &AB, &AE, &9D, &5D, &BD ; 161F: 5D E6 DB... ]..
 EQUB &77, &AB, &BA, &93, &9B, &3B, &EB, &E7, &1B, &D6, &7F, &77, &AB ; 162C: 77 AB BA... w..
 EQUB &7E, &B6, &72, &77, &8B, &25, &F6, &72, &77, &F6, &DB, &6D, &D6 ; 1639: 7E B6 72... ~.r
 EQUB &72, &77, &8B, &79, &D2, &75, &F6, &E4, &6D, &D6, &6E, &AB, &52 ; 1646: 72 77 8B... rw.
 EQUB &8A, &76, &E4, &6D, &F6, &6E, &AB, &D2, &73, &F6, &E4, &6D, &D5 ; 1653: 8A 76 E4... .v.
 EQUB &E4, &6D, &C6, &D7, &6D, &FE, &59, &D2, &0B, &FE, &58, &DB, &72 ; 1660: E4 6D C6... .m.
 EQUB &B5, &0A, &6D, &D6                                              ; 166D: B5 0A 6D... ..m
 EQUS "{yRxv"                                                         ; 1671: 7B 79 52... {yR
 EQUB &DB, &6D, &D1, &C6, &DA, &6D, &EA, &59, &F3, &F3, &F3, &6B, &91 ; 1676: DB 6D D1... .m.
 EQUB &B5, &E4, &6D, &8B, &6E, &D6, &E4, &6D, &B2, &7F, &AB, &AB, &D6 ; 1683: B5 E4 6D... ..m
 EQUB &34, &77, &B2, &3B, &AB, &B2, &D2, &7B, &F6, &DB, &6D, &8B, &B9 ; 1690: 34 77 B2... 4w.
 EQUB &1B                                                             ; 169D: 1B          .
 EQUS "{{{...."                                                       ; 169E: 7B 7B 7B... {{{
 EQUB &CE, &0E, &20, &2C, &84, &84, &84, &84, &BA, &BB, &F9, &FA, &FB ; 16A5: CE 0E 20... ..
 EQUS "9:;"                                                           ; 16B2: 39 3A 3B    9:;
 EQUB &C1, &F5, &76, &77, &DD, &EB, &C6, &3B, &71, &B2, &7A, &8B, &7F ; 16B5: C1 F5 76... ..v
 EQUB &B2, &7E, &AB, &6B, &F6, &67, &77, &C6                          ; 16C2: B2 7E AB... .~.
 EQUS "{zkc[&a"                                                       ; 16CA: 7B 7A 6B... {zk
 EQUB &CB, &78, &37, &0D, &63, &5B, &B1, &4A, &BD, &EB, &6B, &7F, &D2 ; 16D1: CB 78 37... .x7
 EQUB &7C, &FE, &EB, &DE, &70, &FE, &15, &1B, &C6, &4B, &77, &B2, &79 ; 16DE: 7C FE EB... |..
 EQUB &CB, &92, &D2, &7F, &E6, &4B, &77, &D2, &6F, &F6, &13, &77, &C6 ; 16EB: CB 92 D2... ...
 EQUB &DB                                                             ; 16F8: DB          .
 EQUS "wkx7"                                                          ; 16F9: 77 6B 78... wkx
 EQUB 8, &6C, &FE, &15, &C7, &D3, &77, &C2                            ; 16FD: 08 6C FE... .l.
 EQUS "{zK4"                                                          ; 1705: 7B 7A 4B... {zK
 EQUB &D2, &7B, &5B, &FC, &63, &D6, &2C, &77, &B2, &6F, &CB, &68, &BF ; 1709: D2 7B 5B... .{[
 EQUB &70, &AB, &44, &DE, &6F, &8B                                    ; 1716: 70 AB 44... p.D
 EQUS ";[-Z"                                                          ; 171C: 3B 5B 2D... ;[-
 EQUB &D2, &7F, &F6                                                   ; 1720: D2 7F F6    ...
 EQUS "gw7"                                                           ; 1723: 67 77 37    gw7
 EQUB &AD, &6D, &D2                                                   ; 1726: AD 6D D2    .m.
 EQUS "sW,wky"                                                        ; 1729: 73 57 2C... sW,
 EQUB &D2, &83, &F6, &75, &77, &DF, &EB, &C5, &DB, &77, &F1, &5B, &8F ; 172F: D2 83 F6... ...
 EQUB &61, &C6, &BB, &72, &63, &16, &75, &77, &E6, &BB, &72, &D2, &71 ; 173C: 61 C6 BB... a..
 EQUB &E2, &4B, &77, &F1, &33, &D2, &7A, &5B, &0B, &4F, &13, &D1, &37 ; 1749: E2 4B 77... .Kw
 EQUB   0, &63, &D2, &7B, &E6, &5B, &77, &DF, &EB, &C5, &DB, &77, &F1 ; 1756: 00 63 D2... .c.
 EQUB &5B, &8F, &61, &D2, &FB, &E2, &DB, &77, &D2, &79, &E6           ; 1763: 5B 8F 61... [.a
 EQUS ";q7"                                                           ; 176E: 3B 71 37    ;q7
 EQUB &0D, &63, &FD, &15                                              ; 1771: 0D 63 FD... .c.
 EQUS "[&a"                                                           ; 1775: 5B 26 61    [&a
 EQUB &CB, &78, &37, &0D, &63, &DD, &EB, &C6, &C3                     ; 1778: CB 78 37... .x7
 EQUS "wkj["                                                          ; 1781: 77 6B 6A... wkj
 EQUB &CB, &61, &DD, &EB, &CB, &7C, &D2, &3B, &E6, &FB, &77, &AB, &23 ; 1785: CB 61 DD... .a.
 EQUB &25, &C3, &77, &C6, &5B, &77, &8B, &69, &C7, &D3, &77, &D2, &7B ; 1792: 25 C3 77... %.w
 EQUB &5B, &FC, &63, &DE, &6F, &8B                                    ; 179F: 5B FC 63... [.c
 EQUS "x7^c"                                                          ; 17A5: 78 37 5E... x7^
 EQUB &E6, &5B, &77, &D2, &FB, &FE, &74, &DB, &44, &D2, &7B, &5B, &FC ; 17A9: E6 5B 77... .[w
 EQUB &63, &D6, &0D                                                   ; 17B6: 63 D6 0D    c..
 EQUS "wR;"                                                           ; 17B9: 77 52 3B    wR;
 EQUB &AB, &77, &DE, &6F, &8B, &73, &4B, &1A, &BF, &70, &AB, &79, &FF ; 17BC: AB 77 DE... .w.
 EQUB &74, &F3, &6B, &9E, &DF                                         ; 17C9: 74 F3 6B... t.k
 EQUS "tKt"                                                           ; 17CE: 74 4B 74    tKt
 EQUB &E3, &A6, &EB, &77, &8B, &72, &5B, 8, &62, &D2, &3B, &FE, &6F   ; 17D1: E3 A6 EB... ...
 EQUB &AB, &3E, &D2, &7B, &E6                                         ; 17DE: AB 3E D2... .>.
 EQUS "[w["                                                           ; 17E3: 5B 77 5B    [w[
 EQUB &CB, &61, &CB                                                   ; 17E6: CB 61 CB    .a.
 EQUS "t[sa"                                                          ; 17E9: 74 5B 73... t[s
 EQUB &CB, &68, &DF, &EB, &D2, &65, &E2                               ; 17ED: CB 68 DF... .h.
 EQUS "Kw7"                                                           ; 17F4: 4B 77 37    Kw7
 EQUB &0D, &63, &DD, &EB, &C6, &53, &77, &B2, &79, &EB, &78, &37, &AD ; 17F7: 0D 63 DD... .c.
 EQUB &6D, &F1, &5B, &8F, &61, &C6, &BB, &72, &63,   6, &4C, &E6, &E6 ; 1804: 6D F1 5B... m.[
 EQUB &BB, &72, &D2, &B3, &E6                                         ; 1811: BB 72 D2... .r.
 EQUS "Sw["                                                           ; 1816: 53 77 5B    Sw[
 EQUB   8, &62, &D2, &7B, &5B, &0B, &4F, &DD, &EB, &37,   0, &63, &E3 ; 1819: 08 62 D2... .b.
 EQUB &E6, &D3, &77, &DE, &6F, &E6, &CB, &77, &C6, &5B, &77, &B2, &7A ; 1826: E6 D3 77... ..w
 EQUB &CB, &73, &D2,   3, &E6                                         ; 1833: CB 73 D2... .s.
 EQUS "[w7"                                                           ; 1838: 5B 77 37    [w7
 EQUB &AD, &6D, &AB, &80, &DE                                         ; 183B: AD 6D AB... .m.
 EQUS "okt[sa"                                                        ; 1840: 6F 6B 74... okt
 EQUB &DF, &EB, &D2, &65, &E2, &4B, &77, &CB, &4E, &37, &0D, &63, &5B ; 1846: DF EB D2... ...
 EQUB &FD, &62, &DF, &EB, &EB, &6E, &C2, &E3, &77, &B2, &79, &CB, &7C ; 1853: FD 62 DF... .b.
 EQUB &D2, &FB, &E2, &C3, &77, &AB, &66, &D2, &7B, &E2, &5B, &77, &8B ; 1860: D2 FB E2... ...
 EQUB &6D, &D2, &49, &E2, &4B, &77, &C5, &DB, &77, &D2, &3B, &F6, &16 ; 186D: 6D D2 49... m.I
 EQUB &77, &FD, &EA, &DE, &70, &FE, &15, &5B, &E4, &64, &37, &AD, &6D ; 187A: 77 FD EA... w..
 EQUB &FE, &0F, &F5, &65, &62, &F7, &23, &77, &D2, &7B, &FE, &6F, &C2 ; 1887: FE 0F F5... ...
 EQUS "{zK"                                                           ; 1894: 7B 7A 4B    {zK
 EQUB   5, &C2, &3B, &71, &BE, &0F, &AB, &0C, &5B, &7A, &FF, &D9, &7C ; 1897: 05 C2 3B... ..;
 EQUB &C6, &4D, &74, &FE, &0F, &52, &74, &B2, &72, &8B, &79, &D9, &7A ; 18A4: C6 4D 74... .Mt
 EQUB &F1, &63, &1E, &0F, &F6, &0E, &77, &D6, &13, &77, &31, &FE, &0F ; 18B1: F1 63 1E... .c.
 EQUB &D6                                                             ; 18BE: D6          .
 EQUS ",wC"                                                           ; 18BF: 2C 77 43    ,wC
 EQUB &92, &71, &63, &1E, &0F, &B6, &13, &77, &CB, &30, &DE, &F1, &FE ; 18C2: 92 71 63... .qc
 EQUB &46, &DE, &F0, &FE, &45, &D2, &79, &FE, &65, &DE, &37, &AB, &53 ; 18CF: 46 DE F0... F..
 EQUB &43, &15, &15, &77, &DE, &FA, &FE, &FB, &DE, &FF, &5B, &46, &E8 ; 18DC: 43 15 15... C..
 EQUB &DE, &F1, &FE, &44, &FE, &0F, &DE, &F0, &FE                     ; 18E9: DE F1 FE... ...
 EQUS ";[/g["                                                         ; 18F2: 3B 5B 2F... ;[/
 EQUB &A6                                                             ; 18F7: A6          .
 EQUS "gU-w"                                                          ; 18F8: 67 55 2D... gU-
 EQUB &1D, &6F, &55, &A6, &77, &15, &0D, &77, &35, &15, &77, &DE, &FA ; 18FC: 1D 6F 55... .oU
 EQUB &43, &92, &9B, &FE, &FB, &DE, &FF, &92, &7B, &BD, &65, &AB, &AB ; 1909: 43 92 9B... C..
 EQUB &63, &D5, &65, &62, &D7, &23, &77, &1B, &7B, &DB, &7B, &FF, &0F ; 1916: 63 D5 65... c.e
 EQUB &D9, &7C, &C6                                                   ; 1923: D9 7C C6    .|.
 EQUS "{zK["                                                          ; 1926: 7B 7A 4B... {zK
 EQUB &C6, &3B, &71, &B2, &7A, &8B, &7F, &B2, &7E, &AB, &6E, &C6, &D3 ; 192A: C6 3B 71... .;q
 EQUB &77, &BE, &70, &AB, &75, &C6, &5B, &77, &8B, &72, &DB, &7F, &C6 ; 1937: 77 BE 70... w.p
 EQUB &CB, &77, &FE, &0F, &4B, &78, &B1, &6B, &A3, &F7, &7F, &77, &DE ; 1944: CB 77 FE... .w.
 EQUB &0F, &F6, &34, &77, &D6,   8, &77, &F6,   9, &62, &B7,   8, &77 ; 1951: 0F F6 34... ..4
 EQUB &73, &F7,   8, &77, &53, &8B, &77, &D6,   9, &62, &B2, &78, &8B ; 195E: 73 F7 08... s..
 EQUB &7E, &D9                                                        ; 196B: 7E D9       ~.
 EQUS "z[\N"                                                          ; 196D: 7A 5B 5C... z[\
 EQUB &1B, &7B, &D2, &FB, &E6, &DB, &77, &E6, &EB, &77, &D2, &7B, &E6 ; 1971: 1B 7B D2... .{.
 EQUB &E3, &77, &D2, &3B, &E6, &FB, &77, &1B, &D2, &53, &F6, &13, &77 ; 197E: E3 77 D2... .w.
 EQUB &DD, &EB, &FD, &15, &DD, &EB, &C7, &FB, &77, &AB, &70, &85, &E3 ; 198B: DD EB FD... ...
 EQUB &77, &C6, &D3, &77, &E6, &EB, &77, &43, &1B, &A5, &FB, &77, &F3 ; 1998: 77 C6 D3... w..
 EQUB &C2                                                             ; 19A5: C2          .
 EQUS "{zK"                                                           ; 19A6: 7B 7A 4B    {zK
 EQUB &9E, &C2, &3B, &71, &B2, &79, &AB, &A5, &C6, &D3, &77, &D1, &C6 ; 19A9: 9E C2 3B... ..;
 EQUS "{rC"                                                           ; 19B6: 7B 72 43    {rC
 EQUB &82                                                             ; 19B9: 82          .
 EQUS "{rk~2"                                                         ; 19BA: 7B 72 6B... {rk
 EQUB &84, &63, &12, &7A, &B2, &71, &CB, &B3, &C6, &FB, &72, &43, &82 ; 19BF: 84 63 12... .c.
 EQUB &FB                                                             ; 19CC: FB          .
 EQUS "rk~2"                                                          ; 19CD: 72 6B 7E... rk~
 EQUB &84, &63, &12, &7A, &B2, &71, &CB, &CD, &D2, &79, &5B, &FC, &63 ; 19D1: 84 63 12... .c.
 EQUB &DE, &6F, &6B, &D6, &DD, &EB, &E3                               ; 19DE: DE 6F 6B... .ok
 EQUS "[{`"                                                           ; 19E5: 5B 7B 60    [{`
 EQUB &EB, &6B, &E3, &E6, &DB, &77, &D2, &7F, &E2, &3B, &71, &D2, &13 ; 19E8: EB 6B E3... .k.
 EQUB &F6, &AF, &77, &63, &1B, &85, &FB, &77, &37, &82, &61, &D2, &FB ; 19F5: F6 AF 77... ..w
 EQUB &F6                                                             ; 1A02: F6          .
 EQUS "5w7"                                                           ; 1A03: 35 77 37    5w7
 EQUB &82, &61, &D5, &23, &77, &9F, &70, &AB, &6C, &D6, &71, &77, &8B ; 1A06: 82 61 D5... .a.
 EQUB &97, &43, &92, &7A, &F6                                         ; 1A13: 97 43 92... .C.
 EQUS "qw[s"                                                          ; 1A18: 71 77 5B... qw[
 EQUB &EE, &D2, &7E, &5B, &0B                                         ; 1A1C: EE D2 7E... ..~
 EQUS "OC74a"                                                         ; 1A21: 4F 43 37... OC7
 EQUB &F1, &5B, &8F, &61, &C6, &3B, &71, &AB, &70, &DF, &EB, &D2, &7B ; 1A26: F1 5B 8F... .[.
 EQUB &E2, &5B, &77, &D2, &78, &AB, &6A, &B2, &79, &AB, &7D, &5B, &94 ; 1A33: E2 5B 77... .[w
 EQUS "e75a"                                                          ; 1A40: 65 37 35... e75
 EQUB &D2, &0F, &F6, &AF, &77, &D2, &79, &E6                          ; 1A44: D2 0F F6... ...
 EQUS ";qcs"                                                          ; 1A4C: 3B 71 63... ;qc
 EQUB &DF, &EB, &C2, &F3, &77, &63, &12, &7A, &E2, &F3, &77, &53, &1B ; 1A50: DF EB C2... ...
 EQUB &DD, &EB, &43, &C6, &F3, &77, &8B, &60, &D2                     ; 1A5D: DD EB 43... ..C
 EQUS "y[fZ"                                                          ; 1A66: 79 5B 66... y[f
 EQUB &D6                                                             ; 1A6A: D6          .
 EQUS "}w[Ci"                                                         ; 1A6B: 7D 77 5B... }w[
 EQUB &CB, &75, &F1                                                   ; 1A70: CB 75 F1    .u.
 EQUS "[{`"                                                           ; 1A73: 5B 7B 60    [{`
 EQUB &EB, &72, &DD, &EB, &A5, &F3, &77, &DD, &EA, &63, &1B, &5B, &94 ; 1A76: EB 72 DD... .r.
 EQUB &65, &37, &82, &61, &83, &5B, &19, &4F, &63, &16, &86, &77, &D1 ; 1A83: 65 37 82... e7.
 EQUB &D6, &85, &77, &12, &7B, &D3, &A3, &5B, &96, &48, &5B, &B7      ; 1A90: D6 85 77... ..w
 EQUS "Q[[o[+o"                                                       ; 1A9C: 51 5B 5B... Q[[
 EQUB &D2, &FB, &5B, &F9, &49, &D9                                    ; 1AA3: D2 FB 5B... ..[
 EQUS "~[l"                                                           ; 1AA9: 7E 5B 6C    ~[l
 EQUB &FD, &37, &9A, &48, &D9, &44, &C6                               ; 1AAC: FD 37 9A... .7.
 EQUS "{zKC"                                                          ; 1AB3: 7B 7A 4B... {zK
 EQUB &B2, &3B, &CB, &7C, &C6, &3B, &71, &B2, &78, &AB, &56, &C6, &7B ; 1AB7: B2 3B CB... .;.
 EQUB &72, &FE, &5F, &C6, &FB, &72, &FE, &5D, &5B, &D3, &50, &CA, &25 ; 1AC4: 72 FE 5F... r._
 EQUB &B2, &BB, &EB                                                   ; 1AD1: B2 BB EB    ...
 EQUS "aRD"                                                           ; 1AD4: 61 52 44    aRD
 EQUB &D3, &C2, &3B, &71, &B2, &79, &8B, &7F, &B2, &78, &AB, &77, &5B ; 1AD7: D3 C2 3B... ..;
 EQUB &FC, &63, &DE                                                   ; 1AE4: FC 63 DE    .c.
 EQUS "ok~"                                                           ; 1AE7: 6F 6B 7E    ok~
 EQUB &F7                                                             ; 1AEA: F7          .
 EQUS "#wc"                                                           ; 1AEB: 23 77 63    #wc
 EQUB &1B, &B1, &6B, &BB, &43, &1B                                    ; 1AEE: 1B B1 6B... ..k
 EQUS "[{`"                                                           ; 1AF4: 5B 7B 60    [{`
 EQUB &CB, &65, &D5, &76, &77, &E1, &37, &AD                          ; 1AF7: CB 65 D5... .e.
 EQUS "mCWdwkj"                                                       ; 1AFF: 6D 43 57... mCW
 EQUB &FE, &EA, &DE, &70, &FE, &15, &F1, &33, &E3, &33, &5B, &E0, &5B ; 1B06: FE EA DE... ...
 EQUB &13, &D3, &13, &D1, &1B, &D6, &1A, &77, &B2, &59, &AB           ; 1B13: 13 D3 13... ...
 EQUS "q[-Z"                                                          ; 1B1E: 71 5B 2D... q[-
 EQUB &D2, &7B, &F6                                                   ; 1B22: D2 7B F6    .{.
 EQUS "gwC"                                                           ; 1B25: 67 77 43    gwC
 EQUB &1B, &DD, &15, &B2, &58, &AB                                    ; 1B28: 1B DD 15... ...
 EQUS "ju*wk"                                                         ; 1B2E: 6A 75 2A... ju*
 EQUB &88, &C6, &BB, &72, &32, &FB, &E6, &BB, &72, &D2, &53, &AB, &3F ; 1B33: 88 C6 BB... ...
 EQUB &35, &15                                                        ; 1B40: 35 15       5.
 EQUS "w[kg["                                                         ; 1B42: 77 5B 6B... w[k
 EQUB &A6, &67, &CB, &25, &D6, &1A                                    ; 1B47: A6 67 CB... .g.
 EQUS "wR["                                                           ; 1B4D: 77 52 5B    wR[
 EQUB &8B, &13, &5B, &D3, &50, &CA, &25, &B2, &BB, &EB                ; 1B50: 8B 13 5B... ..[
 EQUS "5RD"                                                           ; 1B5A: 35 52 44    5RD
 EQUB &D1, &D6, &1A, &77, &31, &EB, &51, &C7, &3B, &71, &AB           ; 1B5D: D1 D6 1A... ...
 EQUS ";[oi"                                                          ; 1B68: 3B 5B 6F... ;[o
 EQUB &FD, &70, &C6, &7B, &7A, &B2, &3B, &EB                          ; 1B6C: FD 70 C6... .p.
 EQUS "vRD"                                                           ; 1B74: 76 52 44    vRD
 EQUB &D1, &32, &44, &AB, &89, &C6, &3B, &71, &F6, &9D, &77, &D2, &62 ; 1B77: D1 32 44... .2D
 EQUB &5B, &F4, &F3, &D2, &FB, &F6, &18, &77, &43, &1B, &D6           ; 1B84: 5B F4 F3... [..
 EQUS "{zKm"                                                          ; 1B8F: 7B 7A 4B... {zK
 EQUB &C6, &3B, &71, &B2, &7F, &8B, &29, &B2, &7D, &8B, &70, &5B, &94 ; 1B93: C6 3B 71... .;q
 EQUB &65, &FD, &EA                                                   ; 1BA0: 65 FD EA    e..
 EQUS "c[MZc"                                                         ; 1BA3: 63 5B 4D... c[M
 EQUB &1B, &D2, &D1, &F6, &57, &D7, &D2, &7E, &5B, &0B, &4F, &D2, &EB ; 1BA8: 1B D2 D1... ...
 EQUB &F6, &57, &D7, &43, &1B                                         ; 1BB5: F6 57 D7... .W.
 EQUS "[[Z"                                                           ; 1BBA: 5B 5B 5A    [[Z
 EQUB &CB, &91                                                        ; 1BBD: CB 91       ..
 EQUS "C[MZ"                                                          ; 1BBF: 43 5B 4D... C[M
 EQUB &CB, &9F, &DD, &EA, &DE, &41, &FE, &5F, &DE, &47, &FE           ; 1BC3: CB 9F DD... ...
 EQUS "][md"                                                          ; 1BCE: 5D 5B 6D... ][m
 EQUB &EB                                                             ; 1BD2: EB          .
 EQUS "|c[MZ7"                                                        ; 1BD3: 7C 63 5B... |c[
 EQUB &D2, &60, &C6, &3B, &71, &AB, &71, &DF, &70, &C2, &BB, &72, &32 ; 1BD9: D2 60 C6... .`.
 EQUB &FB, &E6, &BB, &72, &63, &1B, &DB, &7C, &C2                     ; 1BE6: FB E6 BB... ...
 EQUS "{zKc"                                                          ; 1BEF: 7B 7A 4B... {zK
 EQUB &C2, &3B, &71, &B2, &7A, &8B, &7F, &B2, &7E, &AB, &76, &F1, &A2 ; 1BF3: C2 3B 71... .;q
 EQUB &DB, &77, &AB, &7C, &D2, &FB, &E2, &DB, &77, &AB, &E8, &F3, &6B ; 1C00: DB 77 AB... .w.
 EQUB &9B, &4B, &F5, &D6, &BD, &77, &FE, &0E, &D2, &7B, &3D, &0E, &11 ; 1C0D: 9B 4B F5... .K.
 EQUB &3D, &0E, &11, &3D, &0E, &11, &63, &FE, &46, &DE, &0E,   6, &BB ; 1C1A: 3D 0E 11... =..
 EQUB &72, &43, &92, &71, &FE, &45, &D6, &BC, &77, &43, &92, &7E, &FE ; 1C27: 72 43 92... rC.
 EQUB &0E, &D2, &7B, &3D, &0E, &11, &3D, &0E, &11, &3D, &0E, &11, &3D ; 1C34: 0E D2 7B... ..{
 EQUB &0E, &11, &63, &12, &5B, &FE, &44, &FE, &0F, &DE, &0E,   6      ; 1C41: 0E 11 63... ..c
 EQUS ";zc"                                                           ; 1C4D: 3B 7A 63    ;zc
 EQUB &12, &78, &FE, &3B, &5B, &0E, &75, &DB, &7A, &5B, &E6, &67, &FE ; 1C50: 12 78 FE... .x.
 EQUB &48, &FD, &49, &DB, &7B, &5B, &E6, &67, &FE, &4B, &FD, &56, &DE ; 1C5D: 48 FD 49... H.I
 EQUB &46, &FE, &0F, &DE, &45, &5B, &0E, &75, &DB, &7A, &D9, &79, &5B ; 1C6A: 46 FE 0F... F..
 EQUB   6, &67, &DB, &7B, &D9, &7B, &D2, &7B, &FE, &1C, &DE, &49, &FE ; 1C77: 06 67 DB... .g.
 EQUB &11, &DE, &48, &FE, &10, &C2, &7B, &77, &FE, &13, &C2, &79, &77 ; 1C84: 11 DE 48... ..H
 EQUB &FE, &12, &5B, &E5, &74, &EE, &54, &DE, &0F, &EE, &57, &1B, &C2 ; 1C91: FE 12 5B... ..[
 EQUB &7B, &77, &FE, &0F, &C2                                         ; 1C9E: 7B 77 FE... {w.
 EQUS "yw1"                                                           ; 1CA3: 79 77 31    yw1
 EQUB &1D, &0F, &73, &31, &1D, &0F, &31, &1D, &0F, &31, &1D, &0F, &53 ; 1CA6: 1D 0F 73... ..s
 EQUB &EB                                                             ; 1CB3: EB          .
 EQUS "x[rk"                                                          ; 1CB4: 78 5B 72... x[r
 EQUB &DD, &0F, &1B, &D9, &79, &D2, &7B, &FE, &0F, &CE, &4F, &63, &0E ; 1CB8: DD 0F 1B... ...
 EQUB &57, &EE, &4F, &CE                                              ; 1CC5: 57 EE 4F... W.O
 EQUS "Tky"                                                           ; 1CC9: 54 6B 79    Tky
 EQUB &BD, &0F, &0E, &4C, &EE, &4C, &CE, &41, &1E, &0F, &EE, &41, &B1 ; 1CCC: BD 0F 0E... ...
 EQUB &6B, &99, &1B, &7B, &DD, &15                                    ; 1CD9: 6B 99 1B... k..
 EQUS "5-w5"                                                          ; 1CDF: 35 2D 77... 5-w
 EQUB &A6, &77, &5B, &B7, &65, &5B, &C0, &67, &DE, &41, &FE, &5F, &B2 ; 1CE3: A6 77 5B... .w[
 EQUB &64, &CB, &2A, &DE, &47, &FE, &5D, &B2, &64, &CB, &32, &D2, &FB ; 1CF0: 64 CB 2A... d.*
 EQUB &FE, &1B, &FE, &77, &D2, &7B, &FE,   2, &F6, &1C, &77, &5B, &82 ; 1CFD: FE 1B FE... ...
 EQUB &66, &CB, &42, &D1, &DE,   2, &43, &9E, &43, &FE,   2, &F1, &9E ; 1D0A: 66 CB 42... f.B
 EQUB &40, &4B, &B5, &AB, &53, &DE,   2, &BE, &77, &CB, &59, &5F, &1B ; 1D17: 40 4B B5... @K.
 EQUB &0B, &65, &D6, &15, &77, &76, &1C, &77, &4B, &7F, &DE           ; 1D24: 0B 65 D6... .e.
 EQUS "Kki"                                                           ; 1D2F: 4B 6B 69    Kki
 EQUB &DD, &15, &DE, &5F, &A6, &7B, &72, &AB, &7C, &DE, &5D, &A6, &FB ; 1D32: DD 15 DE... ...
 EQUB &72, &8B, &DD, &63, &1B, &43, &1B, &FE,   8, &FE, &0C, &3D, &1B ; 1D3F: 72 8B DD... r..
 EQUB &9D, &5F, &5B, &82, &66, &FE, &0D, &9D, &5D, &5B, &82, &66, &FE ; 1D4C: 9D 5F 5B... ._[
 EQUB &0E, &BD, &5F, &5B, &82, &66, &FE, &0F, &BD, &5D, &5B, &D3, &50 ; 1D59: 0E BD 5F... .._
 EQUB &CA                                                             ; 1D66: CA          .
 EQUS "%Rt"                                                           ; 1D67: 25 52 74    %Rt
 EQUB &B2, &7F, &8B, &7F, &B2, &77, &AB, &63, &DE, &40, &BE,   8, &CB ; 1D6A: B2 7F 8B... ...
 EQUB &74, &BE, &0F, &CB, &70, &BE, &0E, &CB, &7C, &BE, &0D, &CB      ; 1D77: 74 BE 0F... t..
 EQUS "x7?f7"                                                         ; 1D83: 78 37 3F... x7?
 EQUB &93, &67, &31, &EB, &74, &31, &CB                               ; 1D88: 93 67 31... .g1
 EQUS "~Rz7"                                                          ; 1D8F: 7E 52 7A... ~Rz
 EQUB &D4, &66, &12                                                   ; 1D93: D4 66 12    .f.
 EQUS "zRx7"                                                          ; 1D96: 7A 52 78... zRx
 EQUB &E6, &66, &31, &FE,   3, &31, &DE, &4C, &EB, &79, &32, &84, &BE ; 1D9A: E6 66 31... .f1
 EQUB &42, &DE,   3, &51, &D3, &C2, &8A, &66, &D1, &31, &DF, &4C, &CB ; 1DA7: 42 DE 03... B..
 EQUB &79, &DF, &42, &31, &E3, &EB, &79, &32, &84, &FE, &79, &CE,   8 ; 1DB4: 79 DF 42... y.B
 EQUB &FE,   3, &CE, &0F, &43, &8E,   8                               ; 1DC1: FE 03 CE... ...
 EQUS "sk~2"                                                          ; 1DC8: 73 6B 7E... sk~
 EQUB &84, &63, &12, &7A, &FE, &0E, &DE                               ; 1DCC: 84 63 12... .c.
 EQUS "y[xvS[|kc"                                                     ; 1DD3: 79 5B 78... y[x
 EQUB &1E, 3, &FE, &0E, &DE, &43, &43, &9E, &0F, &DE, &40, &9E, &0E   ; 1DDC: 1E 03 FE... ...
 EQUS "kx7?f7"                                                        ; 1DE9: 6B 78 37... kx7
 EQUB &93                                                             ; 1DEF: 93          .
 EQUS "g{xz{zyyx["                                                    ; 1DF0: 67 7B 78... g{x
 EQUB &D3, &50, &CA, &25, &B2, &BB, &CB                               ; 1DFA: D3 50 CA... .P.
 EQUS "F3Rt"                                                          ; 1E01: 46 33 52... F3R
 EQUB &D3, &13                                                        ; 1E05: D3 13       ..
 EQUS "1111"                                                          ; 1E07: 31 31 31... 111
 EQUB &BB, &7A, &1B, &B7, &23, &77, &AB, &78, &15, &2D, &77, &C2, &3B ; 1E0B: BB 7A 1B... .z.
 EQUB &71, &B2, &78, &8B, &50, &B2, &79, &8B, &5C, &B2, &7D, &AB,   4 ; 1E18: 71 B2 78... q.x
 EQUB &5B, &D4, &65, &B2, &1F, &CB, &16, &D2, &6B, &FE, &77, &C2      ; 1E25: 5B D4 65... [.e
 EQUS "{qc"                                                           ; 1E31: 7B 71 63    {qc
 EQUB &12, &5B, &FE, 2, &C2, &3B, &72, &12, &7B, &63, &1B, &52, &44   ; 1E34: 12 5B FE... .[.
 EQUB &D3, &5F, &1B                                                   ; 1E41: D3 5F 1B    ._.
 EQUS "k%K"                                                           ; 1E44: 6B 25 4B    k%K
 EQUB &BD, &5B, &D4, &65, &B2, &3B, &CB, &31, &C2, &3B, &71, &B2, &79 ; 1E47: BD 5B D4... .[.
 EQUB &8B, &68, &43, &15, &1C, &77, &C2                               ; 1E54: 8B 68 43... .hC
 EQUS "{qC"                                                           ; 1E5B: 7B 71 43    {qC
 EQUB &92, &1B, &FE, 2, &C2, &3B, &72, &92, &7B, &63, &1B, &C2        ; 1E5E: 92 1B FE... ...
 EQUS "{qC"                                                           ; 1E6A: 7B 71 43    {qC
 EQUB &9E, &43, &FE, &0E, &C2, &3B, &72, &9E, &40, &33, &DE, &0E, &63 ; 1E6D: 9E 43 FE... .C.
 EQUB &12, &9B, &FE, &0E, &13, &12                                    ; 1E7A: 12 9B FE... ...
 EQUS "{Km1"                                                          ; 1E80: 7B 4B 6D... {Km
 EQUB &1D, &0E, &31, &AB, &6B, &DE, &0E, &11, &BE, &0F, &EB           ; 1E84: 1D 0E 31... ..1
 EQUS "rW-wK"                                                         ; 1E8F: 72 57 2D... rW-
 EQUB &7F, &43, &15, &A6, &77, &C2, &3B, &71, &B2, &79, &8B, &7F, &D2 ; 1E94: 7F 43 15... .C.
 EQUB &BB, &FE, &1B, &C2, &7B, &7A, &B2, &3B, &CB, &EF, &C2, &3B, &72 ; 1EA1: BB FE 1B... ...
 EQUB &1B, &DE, &4C, &43, &92, &FB                                    ; 1EAE: 1B DE 4C... ..L
 EQUS "ky2"                                                           ; 1EB4: 6B 79 32    ky2
 EQUB &84, &FE, &0F, &DE, &42, &43, &92, &FB                          ; 1EB7: 84 FE 0F... ...
 EQUS "ky2"                                                           ; 1EBF: 6B 79 32    ky2
 EQUB &84, &BE, &0F, &CB, &79, &DE, &0F, &FE, &0F, &1B, &D2, &7B, &FE ; 1EC2: 84 BE 0F... ...
 EQUB &4F, &FE, &4E, &FE, &4D, &D2, &FB, &FE, &4C, &FE, &42, &C6, &7B ; 1ECF: 4F FE 4E... O.N
 EQUB &71, &FE, &43, &C6, &7B, &72, &FE, &41, &C6, &3B, &72, &FE, &40 ; 1EDC: 71 FE 43... q.C
 EQUB &C6, &FB, &72, &FE, &47, &1B, &C6, &7B, &72, &FE, &5F, &C6, &FB ; 1EE9: C6 FB 72... ..r
 EQUB &72, &FE, &5D, &5B, &D3, &50, &C6, &7B, &7A, &B2, &3B, &EB, &7F ; 1EF6: 72 FE 5D... r.]
 EQUB &72, &BB, &AB, &7C, &C6                                         ; 1F03: 72 BB AB... r..
 EQUS ";rqqqq"                                                        ; 1F08: 3B 72 71... ;rq
 EQUB &EA, &25, &D2, &FB, &E6, &7B, &7A, &1B, &DE, &5F, &E6, &7B, &72 ; 1F0E: EA 25 D2... .%.
 EQUB &DE, &5D, &E6, &FB, &72, &5B, &D3, &50, &CA, &25, &B2, &BB, &EB ; 1F1B: DE 5D E6... .].
 EQUB &46, &F7, &E9                                                   ; 1F28: 46 F7 E9    F..
 EQUS "dRD"                                                           ; 1F2B: 64 52 44    dRD
 EQUB &D3, &C2, &3B, &71, &B2, &78, &8B, &7F, &B2, &7D, &AB, &2D, &E3 ; 1F2E: D3 C2 3B... ..;
 EQUB &72, &3B, &E6, &7B, &7A, &C2, &3B, &71, &B2, &7D, &AB, &70, &C2 ; 1F3B: 72 3B E6... r;.
 EQUB &7B, &71, &E6                                                   ; 1F48: 7B 71 E6    {q.
 EQUS "{qc"                                                           ; 1F4B: 7B 71 63    {qc
 EQUB &D2, &7A, &AB, &70, &C2                                         ; 1F4E: D2 7A AB... .z.
 EQUS "{qc"                                                           ; 1F53: 7B 71 63    {qc
 EQUB &12, &FB, &E6, &7B, &71, &D2, &7B,   2, &3B, &72, &D7, &E9, &64 ; 1F56: 12 FB E6... ...
 EQUB &37, &0D, &64, &33, &D2, &7B, &E6, &7B, &7A, &D2, &9B, &E6, &7B ; 1F63: 37 0D 64... 7.d
 EQUB &71, &13                                                        ; 1F70: 71 13       q.
 EQUS "1111"                                                          ; 1F72: 31 31 31... 111
 EQUB &E6, &3B, &72, &F1, &72, &BB, &EA, &25, &D2, &8E, &E6           ; 1F76: E6 3B 72... .;r
 EQUS ";z["                                                           ; 1F81: 3B 7A 5B    ;z[
 EQUB &B1, &4A, &52, &83, &63, &12, &1B, &E6, &BB, &72, &63, &1B, &43 ; 1F84: B1 4A 52... .JR
 EQUB &1B, &7B, &D2, &7B, &F6, &16, &77, &F6, &36, &77, &F6, &65, &77 ; 1F91: 1B 7B D2... .{.
 EQUB &1B, &5B, &E0, &5B, &CB, &94, &D2, &62, &F6, &E2, &5B, &D6, &16 ; 1F9E: 1B 5B E0... .[.
 EQUS "wk~"                                                           ; 1FAB: 77 6B 7E    wk~
 EQUB 3, &5B, &2D, &E1, &23, &D2, &62, &DB, &63, &D5                  ; 1FAE: 03 5B 2D... .[-
 EQUS "`Z[jY"                                                         ; 1FB8: 60 5A 5B... `Z[
 EQUB &D2, &7B, &F6, &62, &5A, &DD, &15, &D6, &19, &77, &F6, &E1, &5B ; 1FBD: D2 7B F6... .{.
 EQUB &D2, &7B, &35, &E1, &5B, &11, &FE, &64, &C6, &BB, &72, &F6, &61 ; 1FCA: D2 7B 35... .{5
 EQUB &5A, &16, &E1, &5B, &E6, &BB, &72, &DB, &7B, &FF, &73, &D6, &12 ; 1FD7: 5A 16 E1... Z..
 EQUB &77, &5B, &BC, &52, &D6, &62, &5A, &8B, &79, &FE                ; 1FE4: 77 5B BC... w[.
 EQUS "kW6wks"                                                        ; 1FEE: 6B 57 36... kW6
 EQUB &DF, &EA, &5B, &48, &FE                                         ; 1FF4: DF EA 5B... ..[
 EQUS "7W[[^]"                                                        ; 1FF9: 37 57 5B... 7W[
 EQUB &DD, &15, &D2, &7B, &FE, &64, &D6, &61, &5A, &E6, &BB, &72, &D6 ; 1FFF: DD 15 D2... ...
 EQUB &19, &77, &63, &16, &12, &77, &F6, &19, &77, &D6, &11, &77, &43 ; 200C: 19 77 63... .wc
 EQUB &96, &12, &77, &8B, &75, &F6, &11, &77, &F6, &12, &77, &D2, &78 ; 2019: 96 12 77... ..w
 EQUB &F6                                                             ; 2026: F6          .
 EQUS "bZ7"                                                           ; 2027: 62 5A 37    bZ7
 EQUB &B9, &64, &DB                                                   ; 202A: B9 64 DB    .d.
 EQUS "{[="                                                           ; 202D: 7B 5B 3D    {[=
 EQUB &E2, &D2, &79, &FE, &6B, &D6                                    ; 2030: E2 D2 79... ..y
 EQUS "gZc"                                                           ; 2036: 67 5A 63    gZc
 EQUB &1E, &EF, &B2, &53, &EB, &79, &92, &53, &FE, &ED, &DE, &EE, &FE ; 2039: 1E EF B2... ...
 EQUB &EC, &57, &16                                                   ; 2046: EC 57 16    .W.
 EQUS "w+iW5wk~"                                                      ; 2049: 77 2B 69... w+i
 EQUB &D2, &53, &F6, &E2, &5B, &5B, &DE, &FD, &D6                     ; 2051: D2 53 F6... .S.
 EQUS "5wK\"                                                          ; 205A: 35 77 4B... 5wK
 EQUB   3, &5B, &2D, &E1, &43, &15, &AC, &77, &23, &D6, &60, &5A, &FE ; 205E: 03 5B 2D... .[-
 EQUB &6E, &37,   7, &5B, &DE, &ED, &63, &12, &7A, &B2, &53, &EB, &79 ; 206B: 6E 37 07... n7.
 EQUB &92, &53, &FE, &ED, &DF                                         ; 2078: 92 53 FE... .S.
 EQUS "s[1"                                                           ; 207D: 73 5B 31    s[1
 EQUB &EC, &BD, &6E, &AB, &91, &35, &AC, &77, &D6                     ; 2080: EC BD 6E... ..n
 EQUS "$wk~"                                                          ; 2089: 24 77 6B... $wk
 EQUB 3, &5B, &8D, &E2, &23, &37, &E8                                 ; 208D: 03 5B 8D... .[.
 EQUS "d{{{{{{"                                                       ; 2094: 64 7B 7B... d{{
 EQUB &DF, &EA, &BF, &70, &8B, &14, &5B, &7A, &FF, &DF, &EA, &C5, &3B ; 209B: DF EA BF... ...
 EQUB &71, &C6, &69, &5A, &B6, &AF, &77, &CB, &78, &D6, &AF, &77, &FE ; 20A8: 71 C6 69... q.i
 EQUB &FB, &D2, &7B, &F6, &AF                                         ; 20B5: FB D2 7B... ..{
 EQUS "w[F"                                                           ; 20BA: 77 5B 46    w[F
 EQUB &E8, &D6                                                        ; 20BD: E8 D6       ..
 EQUS '"', "wC"                                                       ; 20BF: 22 77 43    "wC
 EQUB &9E, &F1, &FE, &0F, &D6, &2C, &77, &9E, &F0, &6B, &7F, &D2, &7B ; 20C2: 9E F1 FE... ...
 EQUB &8B, &7C, &7D, &0F, &51, &B2, &53, &CB, &43, &F6, &19, &77, &F6 ; 20CF: 8B 7C 7D... .|}
 EQUB &67, &5A, &D6                                                   ; 20DC: 67 5A D6    gZ.
 EQUS '"', "wc"                                                       ; 20DF: 22 77 63    "wc
 EQUB &1E, &F1, &FE, &0F, &D6, &2C, &77, &1E, &F0                     ; 20E2: 1E F1 FE... ...
 EQUS "KX}"                                                           ; 20EB: 4B 58 7D    KX}
 EQUB &0F, &51, &B2, &53, &EB, &79, &D2, &5C, &63, &12, &7A, &43, &96 ; 20EE: 0F 51 B2... .Q.
 EQUB &19, &77, &F6, &11, &77, &F6, &60, &5A, &8B, &70, &B2, &6E, &EB ; 20FB: 19 77 F6... .w.
 EQUB &79, &D2, &6F, &F6, &12, &77, &63, &1B, &43, &1B, &45, &3D,   9 ; 2108: 79 D2 6F... y.o
 EQUB   1, &31, &35, &BA                                              ; 2115: 01 31 35... .15
 EQUS "{{{{"                                                          ; 2119: 7B 7B 7B... {{{
 EQUB &F6, &1A, &77, &D9, &44, &C6                                    ; 211D: F6 1A 77... ..w
 EQUS "{zK~"                                                          ; 2123: 7B 7A 4B... {zK
 EQUB &B1, &6B, &83, &43, &1B, &FD, &EA, &D6, &1A, &77, &E6           ; 2127: B1 6B 83... .k.
 EQUS ";qc"                                                           ; 2132: 3B 71 63    ;qc
 EQUB &1B, &C7, &3B, &71, &D6, &71, &77, &EB, &7C, &82, &34, &5A, &CB ; 2135: 1B C7 3B... ..;
 EQUB &7E, &43, &1B,   2                                              ; 2142: 7E 43 1B... ~C.
 EQUS "4ZRD"                                                          ; 2146: 34 5A 52... 4ZR
 EQUB &F6                                                             ; 214A: F6          .
 EQUS "qwc"                                                           ; 214B: 71 77 63    qwc
 EQUB &1B                                                             ; 214E: 1B          .
 EQUS "xxzyz"                                                         ; 214F: 78 78 7A... xxz
 EQUB &7F, &7B, &D2                                                   ; 2154: 7F 7B D2    .{.
 EQUS "{[fZ"                                                          ; 2157: 7B 5B 66... {[f
 EQUB &DD, &70, &C6                                                   ; 215B: DD 70 C6    .p.
 EQUS ";rc"                                                           ; 215E: 3B 72 63    ;rc
 EQUB &12, &7A, &DD, &EA                                              ; 2161: 12 7A DD... .z.
 EQUS "[Ci"                                                           ; 2165: 5B 43 69    [Ci
 EQUB &CB                                                             ; 2168: CB          .
 EQUS "8C[MZ"                                                         ; 2169: 38 43 5B... 8C[
 EQUB &EB, &74, &5B, &94, &65, &D2, &78, &F6, &37, &77, &D2, &FB, &F6 ; 216E: EB 74 5B... .t[
 EQUB &A5, &77, &AB, &53, &D2, &7B, &5B, &F4, &F3, &DD, &70, &C6, &7B ; 217B: A5 77 AB... .w.
 EQUB &72, &B6, &62, &77, &AB, &69, &C6, &FB, &72, &B6, &61, &77, &AB ; 2188: 72 B6 62... r.b
 EQUB &71, &D2, &BB, &F6, &A5, &77, &D2, &FB, &F6, &0A                ; 2195: 71 D2 BB... q..
 EQUS "w[oi"                                                          ; 219F: 77 5B 6F... w[o
 EQUB &DD, &EA, &FD, &70, &D2, &FB, &F6, &18, &77, &63, &1B, &52, &44 ; 21A3: DD EA FD... ...
 EQUB &F6, &17, &77, &D9, &7B, &93, &52, &44, &D3, &C2, &7B, &7A, &B2 ; 21B0: F6 17 77... ..w
 EQUB &3B, &CB, &8E, &B1, &F5, &10, &77, &8B, &47, &DD, &70, &C6      ; 21BD: 3B CB 8E... ;..
 EQUS "{qC"                                                           ; 21C9: 7B 71 43    {qC
 EQUB &82, &7B, &71, &FE, &0F, &C6, &3B, &72, &82                     ; 21CC: 82 7B 71... .{q
 EQUS ";rK]~"                                                         ; 21D5: 3B 72 4B... ;rK
 EQUB &0F, &AB, &7C, &C2, &3B, &71, &B2, &7D, &8B                     ; 21DA: 0F AB 7C... ..|
 EQUS "`[H"                                                           ; 21E3: 60 5B 48    `[H
 EQUB &FE, &D7, &17, &77, &B5, &10                                    ; 21E6: FE D7 17... ...
 EQUS "wKZ"                                                           ; 21EC: 77 4B 5A    wKZ
 EQUB &D5, &10                                                        ; 21EF: D5 10       ..
 EQUS "wk|"                                                           ; 21F1: 77 6B 7C    wk|
 EQUB &C2                                                             ; 21F4: C2          .
 EQUS "{zRD"                                                          ; 21F5: 7B 7A 52... {zR
 EQUB &D3, &B1, &AB, &8C, &8B, &BC, &D7, &17                          ; 21F9: D3 B1 AB... ...
 EQUS "w[H"                                                           ; 2201: 77 5B 48    w[H
 EQUB &FE, &C2                                                        ; 2204: FE C2       ..
 EQUS "{zRD"                                                          ; 2206: 7B 7A 52... {zR
 EQUB &D3, &B5, &10, &77, &6B, &89, &1B, &FE, &5D, &FF, &2C, &F1, &B2 ; 220A: D3 B5 10... ...
 EQUB &5B, &EB, &7D, &D9, &5B, &92, &5B, &AB, &79, &D2, &FB, &FE, &65 ; 2217: 5B EB 7D... [.}
 EQUB &FD, &5E, &D5, &37, &77, &C6, &FD, &59, &FE, &0F, &C6, &F1, &59 ; 2224: FD 5E D5... .^.
 EQUB &FE, &0E, &DD, &5D, &C6, &F8, &46, &FE, &0B, &C6, &CE, &46, &FE ; 2231: FE 0E DD... ...
 EQUB &0A, &DD, &5E, &D2, &7A, &FE, &6E, &DB, &84, &B3, &DE, &0F, &EA ; 223E: 0A DD 5E... ..^
 EQUB &0B, &B3, &DE, &0E, &EA, &0B, &B3, &DE, &0F, &EA, &0B, &B3, &DE ; 224B: 0B B3 DE... ...
 EQUB &0E, &EA, &0B, &B3, &DE, &0F, &EA, &0B, &B3, &DE, &0E, &EA, &0B ; 2258: 0E EA 0B... ...
 EQUB &B3, &DE, &0F, &EA, &0B, &B3, &DE, &0E, &EA, &0B, &B1, &AB, &AE ; 2265: B3 DE 0F... ...
 EQUB &BD                                                             ; 2272: BD          .
 EQUS "nKr"                                                           ; 2273: 6E 4B 72    nKr
 EQUB &DD                                                             ; 2276: DD          .
 EQUS "eK~"                                                           ; 2277: 65 4B 7E    eK~
 EQUB &9D, &0A                                                        ; 227A: 9D 0A       ..
 EQUS "7>Y"                                                           ; 227C: 37 3E 59    7>Y
 EQUB &9D, &5D, &BD, &2C, &AB, &D5, &1B, &7B, &7B, &D1                ; 227F: 9D 5D BD... .].
 EQUS "..{.."                                                         ; 2289: 2E 2E 7B... ..{
 EQUB &BB                                                             ; 228E: BB          .
 EQUS "Kwx{."                                                         ; 228F: 4B 77 78... Kwx
 EQUB &D1, &84, &7B, &BB, &8B, &87                                    ; 2294: D1 84 7B... ..{
 EQUS "Dtx{"                                                          ; 229A: 44 74 78... Dtx
 EQUB &BB, &8B, &87, &84, &7B, &1B, &7B, &DB                          ; 229E: BB 8B 87... ...
 EQUS "{{{{"                                                          ; 22A6: 7B 7B 7B... {{{
 EQUB &D2, &7A, &FE, &57, &FE, &56, &DE, &7D, &63, &1E, &7F, &11, &D1 ; 22AA: D2 7A FE... .z.
 EQUB &C6, &7B, &D5, &A6, &7B, &D6, &EB, &2A, &D2, &8B, &63, &9E, &7D ; 22B7: C6 7B D5... .{.
 EQUB &FE, &0F                                                        ; 22C4: FE 0F       ..
 EQUS "111"                                                           ; 22C6: 31 31 31    111
 EQUB &D1, &DF, &6B, &DE, &0F                                         ; 22C9: D1 DF 6B... ..k
 EQUS "R|f"                                                           ; 22CE: 52 7C 66    R|f
 EQUB &F8, &46, &63,   2, &D9, &59, &FE, 9, &C6, &CE, &46, &12, &7B   ; 22D1: F8 46 63... .Fc
 EQUB &FE,   8, &DE, &62, &57,   1                                    ; 22DE: FE 08 DE... ...
 EQUS "wkwR"                                                          ; 22E4: 77 6B 77... wkw
 EQUB &B4, &FE, &0F, &DE                                              ; 22E8: B4 FE 0F... ...
 EQUS "bqqRK~"                                                        ; 22EC: 62 71 71... bqq
 EQUB &0F, &F6, &C4, &58, &F6                                         ; 22F2: 0F F6 C4... ...
 EQUS "$Xr;"                                                          ; 22F7: 24 58 72... $Xr
 EQUB &F6, &E1                                                        ; 22FB: F6 E1       ..
 EQUS "X11Rx"                                                         ; 22FD: 58 31 31... X11
 EQUB &D3, &C2, &E9, &59, &FE, &23, &DF, &7D, &FF, &61, &BF, &7F, &CB ; 2302: D3 C2 E9... ...
 EQUB &1C, &1B, &DF, &61, &BF, &7F, &8B, &82, &E3, &52, &7C, &AB, &2D ; 230F: 1C 1B DF... ...
 EQUB &DE,   9, &63, &12, &42, &FE,   9, &DE,   8, &12, &7A, &FE,   8 ; 231C: DE 09 63... ..c
 EQUB &AB, &32, &D2, &7B, &FE, &56, &8B, &9B, &D2, &7B, &FE, &57, &8B ; 2329: AB 32 D2... .2.
 EQUB &A1, &DE, &1A, &71, &FE, &2D, &FE, &57, &AB, &25, &DE,   9, &43 ; 2336: A1 DE 1A... ...
 EQUB &92, &73, &FE, &0B, &DE,   8, &92, &7B, &FE, &0A, &D2, &7B, &FE ; 2343: 92 73 FE... .s.
 EQUB &56, &D2, &83, &AB,   0, &F1, &52, &78, &D1, &DE, &2F, &46, &ED ; 2350: 56 D2 83... V..
 EQUS "Yf{EF"                                                         ; 235D: 59 66 7B... Yf{
 EQUB &E5, &59, &FE, &0F, &CA, 9, &46, &E1, &59, &7E, &0F, &EA, 9     ; 2362: E5 59 FE... .Y.
 EQUS "7jX"                                                           ; 236F: 37 6A 58    7jX
 EQUB &9D,   9, &F3, &FF, &61, &C2, &7B, &D5, &A2, &7B, &D6, &EB, &EA ; 2372: 9D 09 F3... ...
 EQUB &D1, &9E, &4E, &EB, &DC, &BE, &1A, &CB, &D4, &71, &52, &83, &D3 ; 237F: D1 9E 4E... ..N
 EQUB &F1, &52, &78, &D1, &FF, &2D, &CA,   9, &FE, &2F, &46, &E1      ; 238C: F1 52 78... .Rx
 EQUS "Yf;E"                                                          ; 2398: 59 66 3B... Yf;
 EQUB &EA,   9, &DF, &61, &C2, &7B, &D6, &D1, &BE, &4D, &CB, &F2, &43 ; 239C: EA 09 DF... ...
 EQUB &9E, &4E, &EB, &E8, &71, &52, &83, &D3, &BF, &2D, &CB, &DB, &F1 ; 23A9: 9E 4E EB... .N.
 EQUB &52, &78, &D1, &CA,   9, &46, &ED                               ; 23B6: 52 78 D1... Rx.
 EQUS "Yf{E"                                                          ; 23BD: 59 66 7B... Yf{
 EQUB &EA,   9, &E3, &63, &1E,   9, &FE, &0B, &DE,   8, &12, &7B, &FE ; 23C1: EA 09 E3... ...
 EQUB &0A, &E3, &43, &9E, &2D, &31, &F6, &A0, &58, &DE, &23, &63, &EB ; 23CE: 0A E3 43... ..C
 EQUB &77, &DB, &83, &EA, &0B, &DB, &8B, &EA, &0B, &DB, &93, &EA, &0B ; 23DB: 77 DB 83... w..
 EQUB &DB, &9B, &EA, &0B, &DB, &A3, &EA, &0B, &DB, &AB, &EA, &0B, &DB ; 23E8: DB 9B EA... ...
 EQUB &B3, &EA, &0B, &DB, &BB, &EA, &0B, &DB, &C3, &EA, &0B, &DB, &CB ; 23F5: B3 EA 0B... ...
 EQUB &EA, &0B, &DB, &D3, &EA, &0B, &DB, &DB, &EA, &0B, &DB, &E3, &EA ; 2402: EA 0B DB... ...
 EQUB &0B, &DB, &EB, &EA, &0B, &DB, &F3, &EA, &0B, &DB, &FB, &EA, &0B ; 240F: 0B DB EB... ...
 EQUB &DB,   3, &EA, &0B, &DB, &0B, &EA, &0B, &DB, &13, &EA, &0B, &DB ; 241C: DB 03 EA... ...
 EQUB &1B, &EA, &0B, &DB, &23, &EA, &0B, &DB, &2B, &EA, &0B, &DB, &33 ; 2429: 1B EA 0B... ...
 EQUB &EA, &0B, &DB, &3B, &EA, &0B, &DB, &43, &EA, &0B, &DB, &4B, &EA ; 2436: EA 0B DB... ...
 EQUB &0B, &DB, &53, &EA, &0B, &DB, &5B, &EA, &0B, &DB, &63, &EA, &0B ; 2443: 0B DB 53... ..S
 EQUB &DB, &6B, &EA, &0B, &DB, &73, &EA, &0B                          ; 2450: DB 6B EA... .k.
 EQUS "7jX"                                                           ; 2458: 37 6A 58    7jX
 EQUB &D6, &A5, &77, &4B,   2, &D2, &7B, &FE, &7E, &D9,   4, &E6, &FB ; 245B: D6 A5 77... ..w
 EQUB &45, &B1, &6B, &81, &5B, &BF, &5E, &D2, &64, &FE, &61, &5B, &99 ; 2468: 45 B1 6B... E.k
 EQUB &5F, &BD, &61, &DE                                              ; 2475: 5F BD 61... _.a
 EQUS "~2["                                                           ; 2479: 7E 32 5B    ~2[
 EQUB &FE, &7E, &5B, &99, &5F, &DD, &70, &C6, &3B, &72, &FE, &0D, &D9 ; 247C: FE 7E 5B... .~[
 EQUB &65, &F1, &D3, &CA, &0B, &DB, &84, &31, &CB, &7C, &BE, &0D, &EB ; 2489: 65 F1 D3... e..
 EQUB &78, &8B, &7A, &B3, &FF, &0C, &F1                               ; 2496: 78 8B 7A... x.z
 EQUS "qqqR"                                                          ; 249D: 71 71 71... qqq
 EQUB &9B                                                             ; 24A1: 9B          .
 EQUS "~a1"                                                           ; 24A2: 7E 61 31    ~a1
 EQUB &FE, &0F, &F1                                                   ; 24A5: FE 0F F1    ...
 EQUS "RxQ"                                                           ; 24A8: 52 78 51    RxQ
 EQUB &D3, &C2, &A1, &5F, &32, &84, &FE, &5C, &C6, &FB, &7A, &66, &FA ; 24AB: D3 C2 A1... ...
 EQUB &7A, &66, &DB, &7A, &66, &DA, &7A, &5E, &0C, &42, &A1, &5F, &FE ; 24B8: 7A 66 DB... zf.
 EQUB &0E, &DF, &0F, &C2, &FB                                         ; 24C5: 0E DF 0F... ...
 EQUS "E^\~"                                                          ; 24CA: 45 5E 5C... E^\
 EQUB &0E, &E2, &FB, &45, &B1, &6B, &CE, &BD, &61, &6B, &E4, &1B, &FB ; 24CE: 0E E2 FB... ...
 EQUS ";[ks"                                                          ; 24DB: 3B 5B 6B... ;[k
 EQUB &7F, &79, &7A, &DE, &61, &63, &12, &3B, &FE, &0A, &D2, &64, &FE ; 24DF: 7F 79 7A... .yz
 EQUS "c[WN"                                                          ; 24EC: 63 5B 57... c[W
 EQUB &DB, &7B, &FF, &0F, &F3, &FF, &6C, &DF, &63, &CA, &0B, &31, &FE ; 24F0: DB 7B FF... .{.
 EQUB &62, &DD, &70, &5B, &B7, &65, &D9, &79, &D2, &7B, &EE, &FD, &43 ; 24FD: 62 DD 70... b.p
 EQUB &8E, &4C, &EE, &57, &CE, &63, &8E, &41, &EE                     ; 250A: 8E 4C EE... .L.
 EQUS "Tkp"                                                           ; 2513: 54 6B 70    Tkp
 EQUB &AD, &FD, &D2, &7B, &43, &8E, &57, &D2, &7B, &8E, &54, &BE, &0F ; 2516: AD FD D2... ...
 EQUB &EB, &79, &FE, &0F, &B1, &6B, &A0, &DE, &0F, &71, &71, &B2, &7D ; 2523: EB 79 FE... .y.
 EQUB &EB,   5                                                        ; 2530: EB 05       ..
 EQUS "}W]T}V]K}U]J=lq"                                               ; 2532: 7D 57 5D... }W]
 EQUB &EB, &94, &DE, &47, &63, &12, &3B, &FE, 8, &D6, &B5             ; 2541: EB 94 DE... ...
 EQUS "wK\"                                                           ; 254C: 77 4B 5C    wK\
 EQUB &C6                                                             ; 254F: C6          .
 EQUS "-pc"                                                           ; 2550: 2D 70 63    -pc
 EQUB &12, &52, &FE, &77, &D9, &78, &F1, &63, &12, &47, &FE, &76, &DB ; 2553: 12 52 FE... .R.
 EQUB &7B, &CA, &77, &B2,   4, &AB, &0A, &BD, &77, &B1, &6B, &8E, &CA ; 2560: 7B CA 77... {.w
 EQUB &77, &B2,   4, &8B, &1D, &43, &15, &B5, &77, &DD, &6C, &DF, &41 ; 256D: 77 B2 04... w..
 EQUB &DE, &4C, &63, &1E, &54, &FE, &4C, &E3, &1E, &FD, &D3, &DE, &42 ; 257A: DE 4C 63... .Lc
 EQUB &63, &1E, &4A, &FE, &42, &DE,   8, &1E, &F3, &FE,   8, &DE, &4E ; 2587: 63 1E 4A... c.J
 EQUB &63, &1E, &56, &FE, &4E, &DE, &43, &1E, &4B, &FE, &43, &DE, &40 ; 2594: 63 1E 56... c.V
 EQUB &1E, &FC, &FE, &40, &AA,   9, &EB, &7D, &B1, &AB, &B5, &63, &EB ; 25A1: 1E FC FE... ...
 EQUB &7A, &43, &DE                                                   ; 25AE: 7A 43 DE    zC.
 EQUS "c~~"                                                           ; 25B1: 63 7E 7E    c~~
 EQUB &D3, &D2, &7B, &92, &7B, &E2, &FB, &7A, &BD                     ; 25B4: D3 D2 7B... ..{
 EQUS "cKx7"                                                          ; 25BD: 63 4B 78... cKx
 EQUB &96, &5F, &1B, &D2, &7B, &FE, &0B, &FE, &1B, &D2, &24, &FE, &0A ; 25C1: 96 5F 1B... ._.
 EQUB &D2, &64, &FE, &5D, &D2, &64, &FE, &5F, &AB                     ; 25CE: D2 64 FE... .d.
 EQUS "x7AM["                                                         ; 25D7: 78 37 41... x7A
 EQUB &82, &66, &DF, &5F, &51, &EA, &0B, &BD, &5F, &6B, &8F, &BD, &0A ; 25DC: 82 66 DF... .f.
 EQUB &BD, &5D, &6B, &9E, &D2, &5B, &FE,   9, &D9, &65, &F1, &63, &12 ; 25E9: BD 5D 6B... .]k
 EQUB &3B, &FE, &0A, &FE,   8, &DB, &65, &CA, &0B, &31, &EB, &61, &51 ; 25F6: 3B FE 0A... ;..
 EQUB &B3, &AA, &0B, &EB, &79, &CA, &0B, &9D, &0A, &AA, &0B, &EB, &79 ; 2603: B3 AA 0B... ...
 EQUB &CA, &0B, &F3, &AA, &0B, &EB, &79, &CA, &0B, &BD, &0A, &31, &EA ; 2610: CA 0B F3... ...
 EQUB   9, &F3, &6B, &A7, &B1, &6B, &B4, &1B, &DD, &15, &D2, &5B, &FE ; 261D: 09 F3 6B... ..k
 EQUB &0F, &C6                                                        ; 262A: 0F C6       ..
 EQUS ";zs1"                                                          ; 262C: 3B 7A 73... ;zs
 EQUB &1D, &0F, &31, &1D, &0F, &31, &1D, &0F, &31, &1D, &0F           ; 2630: 1D 0F 31... ..1
 EQUS "Skyr"                                                          ; 263B: 53 6B 79... Sky
 EQUB &8B, &FE, &CA, &DE, &0F, &FE, &CB, &C6, &BB, &72, &43, &92, &71 ; 263F: 8B FE CA... ...
 EQUB &FE, &C9, &D2, &3B, &FE, &47, &D2, &77, &FE, &46, &C6, &BB, &72 ; 264C: FE C9 D2... ...
 EQUB &63, &12, &5B, &FE                                              ; 2659: 63 12 5B... c.[
 EQUS "gRDC"                                                          ; 265D: 67 52 44... gRD
 EQUB &92, &5B, &FE, &0F, &DE                                         ; 2661: 92 5B FE... .[.
 EQUS "gqQQRx"                                                        ; 2666: 67 71 51... gqQ
 EQUB &D3, &C2, &A8, &5C, &FE, &60, &E3, &71, &71, &FE, &1D, &E3, &43 ; 266C: D3 C2 A8... ...
 EQUB &92, &79, &FE, &30, &DE, &0F, &43, &92, &71, &FE                ; 2679: 92 79 FE... .y.
 EQUS "[_gKd"                                                         ; 2683: 5B 5F 67... [_g
 EQUB &0B, &76, &C6, &7B, &72, &FE, &78, &C6, &FB, &72, &FE, &66, &37 ; 2688: 0B 76 C6... .v.
 EQUB &B2, &5D, &63, &D2, &64, &86, &FB, &72, &FE, &78, &C6, &7B, &72 ; 2695: B2 5D 63... .]c
 EQUB &FE, &66, &37, &B2, &5D, &0B, &68, &63, &D2, &64, &86, &7B, &72 ; 26A2: FE 66 37... .f7
 EQUB &FE, &78, &63, &D2, &64, &86, &FB, &72, &FE, &66, &37, &B2, &5D ; 26AF: FE 78 63... .xc
 EQUB &C6, &FB, &72, &FE, &78, &63, &D2, &64, &86, &7B, &72, &FE, &66 ; 26BC: C6 FB 72... ..r
 EQUB &D2, &64, &FE, &5D, &D6, &33, &77, &FE, &49, &D2, &7B, &FE, &7E ; 26C9: D2 64 FE... .d.
 EQUB &5B, &AC, &5C, &DE, &49, &F6, &33, &77, &DE                     ; 26D6: 5B AC 5C... [.\
 EQUS "~2["                                                           ; 26DF: 7E 32 5B    ~2[
 EQUB &FE, &7E, &DE, &49, &FE, &4C, &DE, &48, &FE                     ; 26E2: FE 7E DE... .~.
 EQUS "C[WN"                                                          ; 26EB: 43 5B 57... C[W
 EQUB &BD                                                             ; 26EF: BD          .
 EQUS "]Kr"                                                           ; 26F0: 5D 4B 72    ]Kr
 EQUB &DF, &5D, &BF, &66, &AB, &7E, &37, &14, &5C, &63, &1B, &5B, &AC ; 26F3: DF 5D BF... .].
 EQUB &5C, &DF, &49, &BF, &4C, &8B, &53, &EB, &71, &F3                ; 2700: 5C DF 49... \.I
 EQUS "[FS"                                                           ; 270A: 5B 46 53    [FS
 EQUB &BF, &4C, &AB, &83, &8B, &67, &DE                               ; 270D: BF 4C AB... .L.
 EQUS "~2["                                                           ; 2714: 7E 32 5B    ~2[
 EQUB &FE, &7E, &9D, &5D, &DF, &4C, &F3                               ; 2717: FE 7E 9D... .~.
 EQUS "[FS"                                                           ; 271E: 5B 46 53    [FS
 EQUB &BF, &49, &AB, &83, &FF, &4C, &BD, &5D, &DE                     ; 2721: BF 49 AB... .I.
 EQUS "~2["                                                           ; 272A: 7E 32 5B    ~2[
 EQUB &FE, &7E, &DF, &48, &BF, &43, &8B, &53, &CB, &71, &B3           ; 272D: FE 7E DF... .~.
 EQUS "[FS"                                                           ; 2738: 5B 46 53    [FS
 EQUB &BF, &43, &AB, &83, &8B, &67, &DE                               ; 273B: BF 43 AB... .C.
 EQUS "~2["                                                           ; 2742: 7E 32 5B    ~2[
 EQUB &FE, &7E, &9D, &5D, &DF, &43, &B3                               ; 2745: FE 7E 9D... .~.
 EQUS "[FS"                                                           ; 274C: 5B 46 53    [FS
 EQUB &BF, &48, &AB, &83, &FF, &43, &BD, &5D, &DE                     ; 274F: BF 48 AB... .H.
 EQUS "~2["                                                           ; 2758: 7E 32 5B    ~2[
 EQUB &FE                                                             ; 275B: FE          .
 EQUS "~[&RW`wk~[Xi"                                                  ; 275C: 7E 5B 26... ~[&
 EQUB &AB, &78, &37, &A5, &5D, &43, &1B, &DF, &4C, &B3, &BF, &78, &AB ; 2768: AB 78 37... .x7
 EQUB &7E, &FF, &43, &37, &FD, &5C, &DF, &43, &F3, &F3, &BF, &78, &AB ; 2775: 7E FF 43... ~.C
 EQUB &6B, &B3, &FF, &4C, &DF                                         ; 2782: 6B B3 FF... k..
 EQUS "L[FS"                                                          ; 2787: 4C 5B 46... L[F
 EQUB &DF                                                             ; 278B: DF          .
 EQUS "C[FS[&R"                                                       ; 278C: 43 5B 46... C[F
 EQUB &D2, &7B, &FE, &7E, &9D, &5D, &DF                               ; 2793: D2 7B FE... .{.
 EQUS "x[FS"                                                          ; 279A: 78 5B 46... x[F
 EQUB &C2, &9B, &71, &B2, &79, &CB, &57, &E2, &9A, &71, &C2, &FB, &71 ; 279E: C2 9B 71... ..q
 EQUB &E2, &FA, &71, &D2, &5B, &FE, &7E, &BD, &5D, &D2, &84, &E2, &7B ; 27AB: E2 FA 71... ..q
 EQUB &70, &E2, &7A, &70, &E2, &5B, &D3, &E2, &7B, &D3, &D2, &6F, &E2 ; 27B8: 70 E2 7A... p.z
 EQUB &5A, &D3, &E2, &7A, &D3, &DE, &78, &FE                          ; 27C5: 5A D3 E2... Z..
 EQUS "^[0Qc"                                                         ; 27CD: 5E 5B 30... ^[0
 EQUB &1B                                                             ; 27D2: 1B          .
 EQUS "{zZ["                                                          ; 27D3: 7B 7A 5A... {zZ
 EQUB &DF                                                             ; 27D7: DF          .
 EQUS "I[FS"                                                          ; 27D8: 49 5B 46... I[F
 EQUB &8B, &48, &B2, &FB, &8B, &66, &DE, &5F, &FE                     ; 27DC: 8B 48 B2... .H.
 EQUS "I[MS"                                                          ; 27E5: 49 5B 4D... I[M
 EQUB &CB, &74, &B2, &FA, &8B, &88, &B2, &FB, &8B                     ; 27E9: CB 74 B2... .t.
 EQUS "|[MS"                                                          ; 27F2: 7C 5B 4D... |[M
 EQUB &CB, &79, &8B, &82, &DE, &5F, &FE, &48, &1B, &DE, &5F, &FE      ; 27F6: CB 79 8B... .y.
 EQUS "H[US"                                                          ; 2802: 48 5B 55... H[U
 EQUB &CB, &64, &B2, &FB, &8B, &88, &B2                               ; 2806: CB 64 B2... .d.
 EQUS "{7^S[MS"                                                       ; 280D: 7B 37 5E... {7^
 EQUB &CB, &79, &8B, &82, &DE, &5F, &FE, &48, &DE, &49, &FE           ; 2814: CB 79 8B... .y.
 EQUS "_[US"                                                          ; 281F: 5F 5B 55... _[U
 EQUB &CB, &79, &8B, &82, &DE, &5F, &FE, &49, &1B, &43, &1B, &DF, &5F ; 2823: CB 79 8B... .y.
 EQUB &8B, &81, &F3                                                   ; 2830: 8B 81 F3    ...
 EQUS "7FS"                                                           ; 2833: 37 46 53    7FS
 EQUB &DF, &5F, &B3, &BB, &5B, &8B, &94, &57, &6B, &E0                ; 2836: DF 5F B3... ._.
 EQUS "kx7"                                                           ; 2840: 6B 78 37    kx7
 EQUB &89, &4C, &FF, &5F, &FF, &74, &E3, &7E, &7E, &FE, &5A, &D2, &7B ; 2843: 89 4C FF... .L.
 EQUB &FE,   4, &DD, &15, &D2, &FB, &FE, &FB, &63, &DE, &5F, &9E, &78 ; 2850: FE 04 DD... ...
 EQUB &43, &96,   3, &77, &FE, &FD, &6B, &70, &D2, &7B, &43, &9E, &FB ; 285D: 43 96 03... C..
 EQUB &FE, &FB, &D2, &7B, &9E, &FD, &FE, &F8, &D2, &FB, &FE, &F9, &63 ; 286A: FE FB D2... ...
 EQUB &DE, &5D, &9E, &66, &FE, &F3, &6B, &70, &D2, &7B, &43, &9E, &F9 ; 2877: DE 5D 9E... .].
 EQUB &FE, &F9, &D2, &7B, &9E, &F3, &FE, &FE, &5B, &FC, &E9, &DF, &5A ; 2884: FE F9 D2... ...
 EQUB &DE, &F1, &43, &9E, &64, &E2, &DB, &70, &DE, &F0, &9E, &5B, &E2 ; 2891: DE F1 43... ..C
 EQUB &7B, &D3, &5B,   4, &E8                                         ; 289E: 7B D3 5B... {.[
 EQUS "_gKo"                                                          ; 28A3: 5F 67 4B... _gK
 EQUB &0B, &7C, &DD, &5F, &DF, &5D, &37, &AF, &53, &DD, &5D, &D2, &64 ; 28A7: 0B 7C DD... .|.
 EQUB &43, &9E, &5F, &D3, &37, &AF, &53, &0B, &74, &D2, &64, &43, &9E ; 28B4: 43 9E 5F... C._
 EQUB &5F, &D1, &D2, &64, &43, &9E, &5D, &D3, &37, &AF, &53, &D2, &64 ; 28C1: 5F D1 D2... _..
 EQUB &43, &9E, &5D, &D1, &DF, &5F, &FF, &0F, &F1                     ; 28CE: 43 9E 5D... C.]
 EQUS "qqqR"                                                          ; 28D7: 71 71 71... qqq
 EQUB &9B, &7E, &0F, &D3, &F1, &52, &78, &FE, &0F, &63, &12, &7F, &FE ; 28DB: 9B 7E 0F... .~.
 EQUB &24, &CA, &25, &DD, &5A, &E6, &FB, &7A, &B2, &BB, &EB           ; 28E8: 24 CA 25... $.%
 EQUS "iRD"                                                           ; 28F3: 69 52 44    iRD
 EQUB &D3, &C2, &7B, &7A, &B2, &3B, &CB, &8D, &C2, &3B, &72, &FE, &0E ; 28F6: D3 C2 7B... ..{
 EQUS "7eR1111"                                                       ; 2903: 37 65 52... 7eR
 EQUB &FE, &0E, &E3, &31, &D3, &5D, &0F, &C2, &FB, &45, &DF, &0F, &42 ; 290A: FE 0E E3... ...
 EQUB &A1, &5F, &AB, &78, &E6, &FB, &7A, &DD, &15, &D2, &7B, &43, &86 ; 2917: A1 5F AB... ._.
 EQUB &7B, &71, &FE, &FB, &DE, &0E, &86                               ; 2924: 7B 71 FE... {q.
 EQUS ";r[F"                                                          ; 292B: 3B 72 5B... ;r[
 EQUB &E8, &DF, &5A, &DE, &F6, &E2, &9B, &71, &DE, &2B, &E2, &FB, &71 ; 292F: E8 DF 5A... ..Z
 EQUB &C2, &7B, &D3, &BE, &7C, &EB, &6F, &AB, &71, &C2, &DB, &70, &BE ; 293C: C2 7B D3... .{.
 EQUB &53, &EB, &70, &C2, &7B, &D3, &1D,   4, &BE, &69, &EB, &79, &9D ; 2949: 53 EB 70... S.p
 EQUB   4, &DF, &74, &DE,   4, &63, &1B, &DE, &4C, &FE, &5E, &BE, &43 ; 2956: 04 DF 74... ..t
 EQUB &CB, &5C, &BE, &78, &CB                                         ; 2963: CB 5C BE... .\.
 EQUS "q[iQ"                                                          ; 2968: 71 5B 69... q[i
 EQUB &9D, &5E, &DE, &5E, &37, &1A, &52, &DE, &43, &43, &92           ; 296C: 9D 5E DE... .^.
 EQUS "zKi"                                                           ; 2977: 7A 4B 69    zKi
 EQUB &FE, &5E, &BE, &4C, &EB, &77, &BE, &78, &EB                     ; 297A: FE 5E BE... .^.
 EQUS "s[iQ"                                                          ; 2983: 73 5B 69... s[i
 EQUB &DE, &5E, &37, &0E, &52, &1B, &DE                               ; 2987: DE 5E 37... .^7
 EQUS "kRz2z"                                                         ; 298E: 6B 52 7A... kRz
 EQUB &FE, &6B, &D3, &C2, &BF, &52, &FE                               ; 2993: FE 6B D3... .k.
 EQUS "|12"                                                           ; 299A: 7C 31 32    |12
 EQUB &FB, &FE, &69, &C2, &C0, &52, &FE, &6A, &C2, &BA, &52, &FE, &1A ; 299D: FB FE 69... ..i
 EQUB &C2, &C5, &52, &FE, &4E, &63, &1E, &1A, &FE, &4D, &D2, &7B, &FE ; 29AA: C2 C5 52... ..R
 EQUB &53, &FE, &52, &1B                                              ; 29B7: 53 FE 52... S.R
 EQUS "qyw+;"                                                         ; 29BB: 71 79 77... qyw
 EQUB &1B, &0B, &0B                                                   ; 29C0: 1B 0B 0B    ...
 EQUS ";oos"                                                          ; 29C3: 3B 6F 6F... ;oo
 EQUB &FE, &0F, &31, &FE, &7C, &D2, &7B, &11, &FE, &53, &DE           ; 29C7: FE 0F 31... ..1
 EQUS "|12"                                                           ; 29D2: 7C 31 32    |12
 EQUB &FB, &FE, &69, &DE, &0F, &71, &71, &FE, &1A, &31, &52, &87, &72 ; 29D5: FB FE 69... ..i
 EQUB &FB, &FE, &4D, &43, &9E, &1A, &FE                               ; 29E2: FB FE 4D... ..M
 EQUS "N111"                                                          ; 29E9: 4E 31 31... N11
 EQUB &FE, &6A, &D2, &7B, &11, &FE, &52, &D2, &79, &FE, &6B, &1B, &C6 ; 29ED: FE 6A D2... .j.
 EQUB &FB                                                             ; 29FA: FB          .
 EQUS "zRt"                                                           ; 29FB: 7A 52 74    zRt
 EQUB &F6,   4, &71, &8B, &8E, &DE, &5E, &F6, &44, &72, &DE, &5D, &F6 ; 29FE: F6 04 71... ..q
 EQUB &C4, &72, &DB                                                   ; 2A0B: C4 72 DB    .r.
 EQUS "D7H"                                                           ; 2A0E: 44 37 48    D7H
 EQUB &FE                                                             ; 2A11: FE          .
 EQUS "[WN"                                                           ; 2A12: 5B 57 4E    [WN
 EQUB &DE                                                             ; 2A15: DE          .
 EQUS "^~~c"                                                          ; 2A16: 5E 7E 7E... ^~~
 EQUB &1E                                                             ; 2A1A: 1E          .
 EQUS "`RD"                                                           ; 2A1B: 60 52 44    `RD
 EQUB &D1                                                             ; 2A1E: D1          .
 EQUS "W0wK"                                                          ; 2A1F: 57 30 77... W0w
 EQUB &AE, &C6, &FB, &7A, &8B, &B4, &B2, &BB, &EB                     ; 2A23: AE C6 FB... ...
 EQUS "s3[0Q"                                                         ; 2A2C: 73 33 5B... s3[
 EQUB &13, &37, &D5                                                   ; 2A31: 13 37 D5    .7.
 EQUS "ZRt"                                                           ; 2A34: 5A 52 74    ZRt
 EQUB &8B, &69, &B2, &77, &8B, &7F, &B2, &7F, &AB, &53, &33, &DE      ; 2A37: 8B 69 B2... .i.
 EQUS "0Rz"                                                           ; 2A43: 30 52 7A    0Rz
 EQUB &FE, &3E, &13, &AB, &44, &D9, &7B, &DE                          ; 2A46: FE 3E 13... .>.
 EQUS "^>]Rz"                                                         ; 2A4E: 5E 3E 5D... ^>]
 EQUB &8B, &73, &D9, &73, &C6, &0E, &77, &E6, &36, &77, &C6, &62, &56 ; 2A53: 8B 73 D9... .s.
 EQUB &FE, &62, &D2, &7B, &FE, &40, &37, &D2, &51, &D1, &43, &9E, &1D ; 2A60: FE 62 D2... .b.
 EQUB &52, &74, &D3, &52, &78, &B2, &7A, &8B, &9C, &C2, &42, &56, &FE ; 2A6D: 52 74 D3... Rt.
 EQUB &3E, &F1, &52, &7F                                              ; 2A7A: 3E F1 52... >.R
 EQUS "11c"                                                           ; 2A7E: 31 31 63    11c
 EQUB &1E, &30, &B2, &79, &F1, &CB                                    ; 2A81: 1E 30 B2... .0.
 EQUS "yrk"                                                           ; 2A87: 79 72 6B    yrk
 EQUB &FE, &4F, &D1, &D2, &FB, &FE, &40, &C6, &62, &56, &FE, &62, &5B ; 2A8A: FE 4F D1... .O.
 EQUB &D2, &51, &DE                                                   ; 2A97: D2 51 DE    .Q.
 EQUS "O2k"                                                           ; 2A9A: 4F 32 6B    O2k
 EQUB &D1, &C6, &62, &56, &FE, &62, &DE                               ; 2A9D: D1 C6 62... ..b
 EQUS "@r;"                                                           ; 2AA4: 40 72 3B    @r;
 EQUB &FE, &40, &DF, &6B, &BB, &79, &CB, &6F, &5B, &17, &56, &CB, &77 ; 2AA7: FE 40 DF... .@.
 EQUB &5B, &D1, &59, &DF, &6B, &C2, &57, &7B, &B2, &7A, &8B, &70, &5B ; 2AB4: 5B D1 59... [.Y
 EQUB &F6, &52, &5B, &17, &56, &CB, &78, &5B, &D1, &59, &1B, &D9, &2B ; 2AC1: F6 52 5B... .R[
 EQUB &5B, &B1, &4A, &E6, &7B, &D6, &B1, &6B, &8C, &D6, &29, &77, &AB ; 2ACE: 5B B1 4A... [.J
 EQUB &7F, &D2, &63, &AB                                              ; 2ADB: 7F D2 63... ..c
 EQUS "}[*Oc"                                                         ; 2ADF: 7D 5B 2A... }[*
 EQUB &12, &75, &F6, &73, &77, &D2, &FB                               ; 2AE4: 12 75 F6... .u.
 EQUS "[YP"                                                           ; 2AEB: 5B 59 50    [YP
 EQUB &D2, &7B, &5B, &F8, &50, &D2                                    ; 2AEE: D2 7B 5B... .{[
 EQUS "z[YP"                                                          ; 2AF4: 7A 5B 59... z[Y
 EQUB &D2, &3B, &5B, &F8, &50, &D2, &65, &FE, &5D, &D2, &65, &FE, &5F ; 2AF8: D2 3B 5B... .;[
 EQUB &5B,   7, &57, &5B, &D3, &50, &F1                               ; 2B05: 5B 07 57... [.W
 EQUS "qqqqj%"                                                        ; 2B0C: 71 71 71... qqq
 EQUB &EA, &25, &BD, &5F, &6B, &96, &BD, &5D, &6B, &9E, &D2           ; 2B12: EA 25 BD... .%.
 EQUS "y[YP"                                                          ; 2B1D: 79 5B 59... y[Y
 EQUB &1B, &FE, &67, &D2, &64, &FE, &5D, &D2, &64, &FE, &5F, &5B, &D3 ; 2B21: 1B FE 67... ..g
 EQUB &50, &DE, &67, &8B                                              ; 2B2E: 50 DE 67... P.g
 EQUS ">K;1"                                                          ; 2B32: 3E 4B 3B... >K;
 EQUB &CA, &25, &CB                                                   ; 2B36: CA 25 CB    .%.
 EQUS "j1111"                                                         ; 2B39: 6A 31 31... j11
 EQUB &FE, &0F, &CA                                                   ; 2B3E: FE 0F CA    ...
 EQUS "%qqqq~"                                                        ; 2B41: 25 71 71... %qq
 EQUB &0F, &37, 3, &50, &43, &92, &FB                                 ; 2B47: 0F 37 03... .7.
 EQUS "sk~2"                                                          ; 2B4E: 73 6B 7E... sk~
 EQUB &84, &63, &12, &7A, &FE, &0E, &D6                               ; 2B52: 84 63 12... .c.
 EQUS "sw[xvS[|kc"                                                    ; 2B59: 73 77 5B... sw[
 EQUB &12                                                             ; 2B63: 12          .
 EQUS "}ky"                                                           ; 2B64: 7D 6B 79    }ky
 EQUB &D2, &7B, &63, &12, &7A, &B2, &77, &EB, &79, &D2, &70, &37,   3 ; 2B67: D2 7B 63... .{c
 EQUB &50, &5B, &B1, &4A, &EA, &25, &BD, &5F, &6B, &D5, &BD, &5D, &6B ; 2B74: 50 5B B1... P[.
 EQUB &DD, &1B, &FE, &1D, &D2, &79, &FE, &6E, &D2, &64, &FE, &5D, &D2 ; 2B81: DD 1B FE... ...
 EQUB &7B, &5B, &C7, &50, &BD, &5D, &6B, &8C, &D2, &64, &FE, &5F, &D2 ; 2B8E: 7B 5B C7... {[.
 EQUB &FB, &5B, &C7, &50, &BD, &5F, &6B, &8C, &BD, &6E, &AB, &99, &1B ; 2B9B: FB 5B C7... .[.
 EQUB &DE                                                             ; 2BA8: DE          .
 EQUS "_qqqR"                                                         ; 2BA9: 5F 71 71... _qq
 EQUB &9B, &7E, &5D, &D3, &DE                                         ; 2BAE: 9B 7E 5D... .~]
 EQUS "_Rxc"                                                          ; 2BB3: 5F 52 78... _Rx
 EQUB &12, &7F, &FE, &24, &1B, &7E, &1D, &FE, &67, &D9, &59, &F1      ; 2BB7: 12 7F FE... ...
 EQUS "Rd_gk~"                                                        ; 2BC3: 52 64 5F... Rd_
 EQUB &FE, &5D, &37, &AB, &50, &FE, &5F, &5B, &D3, &50, &CA, &25, &E6 ; 2BC9: FE 5D 37... .]7
 EQUB &7B, &D6, &B1, &6B, &9C                                         ; 2BD6: 7B D6 B1... {..
 EQUS "_g+6"                                                          ; 2BDB: 5F 67 2B... _g+
 EQUB &D9, &64, &C6, &7A, &D6, &A6, &79, &D6, &8B, &56, &CB, &6B, &A6 ; 2BDF: D9 64 C6... .d.
 EQUB &7B, &D6, &8B, &5D, &CB, &5F, &C6, &79, &D6, &A6, &7B, &D6      ; 2BEC: 7B D6 8B... {..
 EQUS "7sW"                                                           ; 2BF8: 37 73 57    7sW
 EQUB &A6, &7B, &D6, &8B, &6D, &EB, &6F, &C6, &7B, &D6, &A6, &79, &D6 ; 2BFB: A6 7B D6... .{.
 EQUB &EB, &7D, &C6, &7B, &D6                                         ; 2C08: EB 7D C6... .}.
 EQUS "7hW"                                                           ; 2C0D: 37 68 57    7hW
 EQUB &C6, &79, &D6, &E6, &7A, &D6, &B1, &6B, &B3, &57, &0A           ; 2C10: C6 79 D6... .y.
 EQUS "wKp"                                                           ; 2C1B: 77 4B 70    wKp
 EQUB &D2, &F3, &E6, &7B, &7A, &B1, &D2, &6D, &E6                     ; 2C1E: D2 F3 E6... ...
 EQUS "{z7"                                                           ; 2C27: 7B 7A 37    {z7
 EQUB &19, &57, &D9, &7B, &D2, &7B, &FE, &0E, &C6, &7B, &D6, &63,   6 ; 2C2A: 19 57 D9... .W.
 EQUB &7A, &D6, &EB, &78, &63, &9D, &0E,   6, &79, &D6, &EB, &78, &63 ; 2C37: 7A D6 EB... z..
 EQUB &9D, &0E,   6, &78, &D6, &EB, &78, &63, &9D, &0E, &3D, &0E, &11 ; 2C44: 9D 0E 06... ...
 EQUB &3D, &0E, &11, &E6, &7B, &D6, &93, &9B, &5B, &EB, &A9, &C6, &55 ; 2C51: 3D 0E 11... =..
 EQUB &D6, &E6, &66, &74, &D9, &64, &F1                               ; 2C5E: D6 E6 66... ..f
 EQUS "_gk~"                                                          ; 2C65: 5F 67 6B... _gk
 EQUB &FE, &5D, &37, &0B, &57, &FE, &5F, &5B, &D3, &50, &C6, &7B, &D6 ; 2C69: FE 5D 37... .]7
 EQUB &EA, &25, &B1, &6B, &92, &1B, &5B, &D3, &50, &CA                ; 2C76: EA 25 B1... .%.
 EQUS "%Rt"                                                           ; 2C80: 25 52 74    %Rt
 EQUB &FE, 8, &9D, &5F, &5B, &D3, &50, &CA                            ; 2C83: FE 08 9D... ...
 EQUS "%Rt"                                                           ; 2C8B: 25 52 74    %Rt
 EQUB &FE, &0D, &9D, &5D, &5B, &D3, &50, &CA                          ; 2C8E: FE 0D 9D... ...
 EQUS "%Rt"                                                           ; 2C96: 25 52 74    %Rt
 EQUB &FE, &0E, &BD, &5F, &5B, &D3, &50, &CA                          ; 2C99: FE 0E BD... ...
 EQUS "%Rt"                                                           ; 2CA1: 25 52 74    %Rt
 EQUB &FE, &0F, &BD, &5D, &DE,   8, &BE, &0D, &8B, &42, &BE, &0F, &8B ; 2CA4: FE 0F BD... ...
 EQUB &6D, &DE, &0E, &BE, &0D, &8B, &78, &D9, &77, &1B, &BE, &0F, &AB ; 2CB1: 6D DE 0E... m..
 EQUB &68, &D9, &79, &BE,   8, &CB, &79, &D9, &70, &1B, &DE, &0E, &BE ; 2CBE: 68 D9 79... h.y
 EQUB &0D, &8B, &6B, &BE, &0F, &8B, &78, &D9, &7F, &1B, &D9, &75, &BE ; 2CCB: 0D 8B 6B... ..k
 EQUB &0D, &EB, &79, &D9, &7C, &1B, &D9, &7E, &BE, &0F, &EB, &79, &D9 ; 2CD8: 0D EB 79... ..y
 EQUB &76, &1B, &BE, &0F, &8B, &67, &DE, &0E, &BE, &0F, &8B, &76, &BE ; 2CE5: 76 1B BE... v..
 EQUB &0D, &AB, &B8, &D9, &7D, &BE, &0F, &EB, &79, &D9, &74, &1B, &D9 ; 2CF2: 0D AB B8... ...
 EQUB &7A, &BE, &0D, &EB, &79, &D9, &72, &1B, &BE, &0E, &8B, &7C, &D9 ; 2CFF: 7A BE 0D... z..
 EQUB &71, &EB, &79, &D9, &78, &1B, &D9, &7B, &1B, &7A, &5A, &84, &64 ; 2D0C: 71 EB 79... q.y
 EQUB &47, &7F, &7F                                                   ; 2D19: 47 7F 7F    G..
 EQUS "sss"                                                           ; 2D1C: 73 73 73    sss
 EQUB &7F, &73, &7B, &7F, &73, &7F, &7F, &73, &73, &7F                ; 2D1F: 7F 73 7B... .s{
 EQUS "{{s"                                                           ; 2D29: 7B 7B 73    {{s
 EQUB &7F                                                             ; 2D2C: 7F          .
 EQUS "s{s"                                                           ; 2D2D: 73 7B 73    s{s
 EQUB &7F, &7B, &7B, &7F, &73, &7F, &7B, &7F                          ; 2D30: 7F 7B 7B... .{{
 EQUS "s{{{{{{zz{{{{{{zz"                                             ; 2D38: 73 7B 7B... s{{
 EQUB &DF                                                             ; 2D49: DF          .
 EQUS ">+|c"                                                          ; 2D4A: 3E 2B 7C... >+|
 EQUB &12                                                             ; 2D4E: 12          .
 EQUS "ZRD"                                                           ; 2D4F: 5A 52 44    ZRD
 EQUB &B3, &B3, &F6, &3B, &77, &F6                                    ; 2D52: B3 B3 F6... ...
 EQUS "8w2["                                                          ; 2D58: 38 77 32... 8w2
 EQUB &F6                                                             ; 2D5C: F6          .
 EQUS ":wc"                                                           ; 2D5D: 3A 77 63    :wc
 EQUB 2                                                               ; 2D60: 02          .
 EQUS "nVRD"                                                          ; 2D61: 6E 56 52... nVR
 EQUB &F6, &39, &77, &D9, &78, &AB, &59, &DE                          ; 2D65: F6 39 77... .9w
 EQUS "^~~_@K"                                                        ; 2D6D: 5E 7E 7E... ^~~
 EQUB &AE, &0B, &28, &F6, &3B, &77, &F6                               ; 2D73: AE 0B 28... ..(
 EQUS "?w2["                                                          ; 2D7A: 3F 77 32... ?w2
 EQUB &F6                                                             ; 2D7E: F6          .
 EQUS ":wc"                                                           ; 2D7F: 3A 77 63    :wc
 EQUB &12, &7A, &F6                                                   ; 2D82: 12 7A F6    .z.
 EQUS "9w2["                                                          ; 2D85: 39 77 32... 9w2
 EQUB &F6, &38, &77, &D9, &7F, &FD, &6C, &37, &B2, &56, &D2, &BB, &FE ; 2D89: F6 38 77... .8w
 EQUB &17, &DF, &6C, &CA, &47, &D1, &C6, &DB, &70, &63, &1E, &52, &FE ; 2D96: 17 DF 6C... ..l
 EQUB &0F, &C6, &7B, &D3, &1E, &6A, &7D, &0F, &51, &5D, &0F, &51, &5D ; 2DA3: 0F C6 7B... ..{
 EQUB &0F, &51, &E6, &DB, &DC, &DE, &0F                               ; 2DB0: 0F 51 E6... .Q.
 EQUS "QR|"                                                           ; 2DB7: 51 52 7C    QR|
 EQUB &B2, &7F, &EB, &79, &72, &83, &E6, &3B, &70, &F3, &6B, &A8, &37 ; 2DBA: B2 7F EB... ...
 EQUB &89, &56, &D2, &7B, &FE, &17, &DF, &6C, &CA, &47, &D1, &C6, &DB ; 2DC7: 89 56 D2... .V.
 EQUB &70, &63, &1E, &52, &FE, &0F, &C6, &7B, &D3, &1E, &6A, &B2, &5B ; 2DD4: 70 63 1E... pc.
 EQUB &CB, &CB, &7D, &0F, &51, &7D, &0F, &51, &7D, &0F, &51, &E6, &DB ; 2DE1: CB CB 7D... ..}
 EQUB &DC, &F3, &6B, &A6, &D2, &7B, &FE, &7D, &FE, &4A, &FE, &65, &D2 ; 2DEE: DC F3 6B... ..k
 EQUB &84, &FE, &7F, &FE, &4B, &FE,   4, &DB, &7B, &FF, &31, &CA, &47 ; 2DFB: 84 FE 7F... ...
 EQUB &D1, &B3, &CA, &47, &D3, &D2, &D6, &FE, &79, &C2, &FB, &71, &43 ; 2E08: D1 B3 CA... ...
 EQUB &86, &FB, &71, &FE, &77, &C2, &9B, &71, &86, &9B                ; 2E15: 86 FB 71... ..q
 EQUS "qkl"                                                           ; 2E1F: 71 6B 6C    qkl
 EQUB &FE, &0D, &9D, &79, &FD, &0F, &FF, &0E, &DD, &0E, &DF, &0F, &D2 ; 2E22: FE 0D 9D... ...
 EQUB &7B, &43, &9E, &77, &FE, &77, &D2, &7B, &9E, &0D, &FE, &0D, &5F ; 2E2F: 7B 43 9E... {C.
 EQUB &17, &2B, &68, &C2                                              ; 2E3C: 17 2B 68... .+h
 EQUS ";pf;p"                                                         ; 2E40: 3B 70 66... ;pf
 EQUB &8B, &70, &DE, &0D, &AB, &7F, &DE, &77, &8B                     ; 2E45: 8B 70 DE... .p.
 EQUS "F7yK"                                                          ; 2E4E: 46 37 79... F7y
 EQUB &DE, &0D, &8B, &70, &D2, &7B, &E2, &3B, &70, &E6                ; 2E52: DE 0D 8B... ...
 EQUS ";p7yK"                                                         ; 2E5C: 3B 70 37... ;p7
 EQUB &DE, &77, &8B, &1C, &C2, &9B, &71, &FE, &45, &C2, &FB, &71, &FE ; 2E61: DE 77 8B... .w.
 EQUB &61, &C6, &9B, &71, &FE, &44, &C6, &FB, &71, &FE, &6D, &C2, &DB ; 2E6E: 61 C6 9B... a..
 EQUB &DC, &FE, &63, &C6, &DB, &DC, &FE, &42, &D2, &7B, &FE, &3A, &FE ; 2E7B: DC FE 63... ..c
 EQUB &39, &5B, &9F, &55, &DF, &31, &B3, &BF, &6C, &8B, &78, &37, &7F ; 2E88: 39 5B 9F... 9[.
 EQUB &55, &DE, &65, &BE, &6C, &AB, &59, &C6, &9B, &71, &AB, &66, &C7 ; 2E95: 55 DE 65... U.e
 EQUB &FB, &71, &BF, &29, &EB, &6D, &BF, &2A, &CB, &69, &FF, &7F, &FF ; 2EA2: FB 71 BF... .q.
 EQUB &7D, &DE, &4B, &E2, &7B, &D6, &DE, &4A, &E2, &7B, &D5, &D2, &7B ; 2EAF: 7D DE 4B... }.K
 EQUB &FE,   4, &DE,   4, &AB, &73, &DE, &7D, &BE, &7F, &EB, &79, &63 ; 2EBC: FE 04 DE... ...
 EQUB &1B, &43, &1B, &C6, &DB, &DC, &BE, &4A, &EB, &79, &FE, &4A, &BE ; 2EC9: 1B 43 1B... .C.
 EQUB &4B, &CB, &79, &FE, &4B, &9D, &65, &37, &F7, &55, &37, &C6, &4B ; 2ED6: 4B CB 79... K.y
 EQUB &1B, &DE                                                        ; 2EE3: 1B DE       ..
 EQUS "DKk"                                                           ; 2EE5: 44 4B 6B    DKk
 EQUB &AB, &82, &DE, &6D, &BE, &2A, &CB, &88, &BE, &7F, &CB, &73, &BE ; 2EE8: AB 82 DE... ...
 EQUB &29, &CB, &79, &DE, &29, &FE, &7F, &DE, &45, &4B, &98, &AB, &75 ; 2EF5: 29 CB 79... ).y
 EQUB &DE, &61, &BE, &29, &EB, &A0, &BE, &7D, &EB, &70, &BE, &2A, &EB ; 2F02: DE 61 BE... .a.
 EQUB &7E, &DE, &2A, &43, &92, &7A, &FE, &7D, &DE                     ; 2F0F: 7E DE 2A... ~.*
 EQUS ":~9"                                                           ; 2F18: 3A 7E 39    :~9
 EQUB &AB, &B8, &DE, &63, &43, &9E, &42, &CB, &70, &32, &84, &63, &12 ; 2F1B: AB B8 DE... ...
 EQUB &7A, &FE, &76, &D9, &93, &AB, &7F, &FE, &76, &D9, &B1, &DF, &76 ; 2F28: 7A FE 76... z.v
 EQUB &BF, &77, &DF, &61, &DE, &79, &CB, &4F, &F6, &1A, &54, &F7, &1B ; 2F35: BF 77 DF... .w.
 EQUB &54, &F5, &25, &54, &DF, &77, &B3, &DE                          ; 2F42: 54 F5 25... T.%
 EQUS "w12"                                                           ; 2F4A: 77 31 32    w12
 EQUB &84, &63, &DD, &45, &AB, &18, &DD                               ; 2F4D: 84 63 DD... .c.
 EQUS "c7$T"                                                          ; 2F54: 63 37 24... c7$
 EQUB &1E, &76, &EB, &78, &9E, &77, &93, &F5, &7B, &D6, &B5, &1B, &54 ; 2F58: 1E 76 EB... .v.
 EQUB &8B, &7D, &F3, &AB, &95, &FF,   4, &1B, &DB, &7B, &8B, &82, &F6 ; 2F65: 8B 7D F3... .}.
 EQUB &D4, &54, &F7, &D5, &54, &F5, &DA, &54, &DB, &7C, &B2, &D6, &8B ; 2F72: D4 54 F7... .T.
 EQUB &7D, &9B, &B1, &8B, &7D, &AB, &7D, &9B, &B1, &8B, &79, &DB, &71 ; 2F7F: 7D 9B B1... }..
 EQUB &F7, &DE, &54, &DF, &76, &B3, &DE                               ; 2F8C: F7 DE 54... ..T
 EQUS "v12"                                                           ; 2F93: 76 31 32    v12
 EQUB &84, &63, &DD, &45, &AB, &3B, &DD, &63, &37, &D6, &54, &93, &1E ; 2F96: 84 63 DD... .c.
 EQUB &77, &EB, &7C, &9E, &76, &B5, &D5, &54, &8B, &BB, &F5, &7B, &D6 ; 2FA3: 77 EB 7C... w.|
 EQUB &F3, &AB, &95, &37, &11, &54, &95, &1B, &54, &D5, &25, &54, &F5 ; 2FB0: F3 AB 95... ...
 EQUB &B1, &54, &DD, &63, &37, &B0, &54, &1E, &76, &EB, &78, &9E, &77 ; 2FBD: B1 54 DD... .T.
 EQUB &93, &B5, &1B, &54, &8B, &7D, &F3, &AB, &8A, &37, &17, &54, &B5 ; 2FCA: 93 B5 1B... ...
 EQUB &1B, &54, &37, &1C, &54, &95, &D5, &54, &D5, &DA, &54, &F5, &91 ; 2FD7: 1B 54 37... .T7
 EQUB &54, &DD, &63, &37, &8D, &54, &93, &1E, &77, &EB, &7C, &9E, &76 ; 2FE4: 54 DD 63... T.c
 EQUB &B5, &D5, &54, &8B, &7D, &F3, &AB, &8A, &37, &17, &54, &B5, &D5 ; 2FF1: B5 D5 54... ..T
 EQUB &54, &37, &CB, &54, &FD, &75, &D2, &7B, &FE, &3B, &C2, &DB, &DC ; 2FFE: 54 37 CB... T7.
 EQUB &43, &86, &DB, &DC, &FE, &0F, &C2, &3B, &70, &86, &3B, &70, &FE ; 300B: 43 86 DB... C..
 EQUS "q[|k"                                                          ; 3018: 71 5B 7C... q[|
 EQUB &FE, &0E, &7E, &0D, &8B, &75, &3D, &0D, &1D, &77, &3D, &0E, &1D ; 301C: FE 0E 7E... ..~
 EQUB &0F                                                             ; 3029: 0F          .
 EQUS "C];1"                                                          ; 302A: 43 5D 3B... C];
 EQUB &AB, &89, &DD, &77, &9B, &84, &8B, &97, &DD, &0F, &9B, &84, &8B ; 302E: AB 89 DD... ...
 EQUB &9D, &DE, &0E                                                   ; 303B: 9D DE 0E    ...
 EQUS "_q[|k"                                                         ; 303E: 5F 71 5B... _q[
 EQUB &FE, &38, &DE, &0F, &FE, &41, &C2, &DB, &DC, &FE, &42, &C2, &3B ; 3043: FE 38 DE... .8.
 EQUB &70, &FE, &39, &C2, &9B, &71, &FE, &44, &C2, &FB, &71, &FE, &6D ; 3050: 70 FE 39... p.9
 EQUB &DE, &3B, &8B, &52, &DE, &6D, &FE, &61, &43, &9E, &77, &FE, &6D ; 305D: DE 3B 8B... .;.
 EQUB &DE, &44, &FE, &45, &92, &7B, &FE, &44, &DE, &42, &FE, &63, &43 ; 306A: DE 44 FE... .D.
 EQUB &9E, &41, &FE, &42, &DE, &39, &FE, &3A, &9E, &38, &FE, &39, &5B ; 3077: 9E 41 FE... .A.
 EQUB &9F, &55, &BD, &3B, &AB, &AC, &DE, &6D, &FE, &61, &DE, &44, &FE ; 3084: 9F 55 BD... .U.
 EQUB &45, &DE, &42, &FE, &63, &DE, &39, &FE, &3A, &DD, &75, &C6, &FB ; 3091: 45 DE 42... E.B
 EQUB &71, &FE, &6D, &C6, &9B, &71, &FE, &44, &C6, &DB, &DC, &FE, &42 ; 309E: 71 FE 6D... q.m
 EQUB &C6, &3B, &70, &FE, &39, &DE, &61, &43, &9E, &6D, &FE, &77, &5B ; 30AB: C6 3B 70... .;p
 EQUB &9F, &55, &37, &F7, &55, &DE, &63, &43, &9E, &42, &FE, &76, &DE ; 30B8: 9F 55 37... .U7
 EQUB &3A, &9E                                                        ; 30C5: 3A 9E       :.
 EQUS "9kk"                                                           ; 30C7: 39 6B 6B    9kk
 EQUB &D2, &7B, &43, &9E, &76, &FE, &76, &D9, &93, &D2, &7B, &DB, &9D ; 30CA: D2 7B 43... .{C
 EQUB &37, &9B, &4B, &D9, &B1, &D2, &84, &DB, &BD, &FF, &0F, &FE, &0D ; 30D7: 37 9B 4B... 7.K
 EQUB &DF, &76, &BF, &77, &DF, &61, &DE, &79, &CB, &21, &F6, &5A, &4A ; 30E4: DF 76 BF... .v.
 EQUB &F5, &62, &4A, &DE, &45, &8B, &7A, &B3, &F7, &5B, &4A, &DE, &0F ; 30F1: F5 62 4A... .bJ
 EQUB &F6, &3B, &4A, &DF, &77, &E3, &31, &32, &84, &63, &B3, &FF, &0E ; 30FE: F6 3B 4A... .;J
 EQUB &DD, &63, &5B, &DF                                              ; 310B: DD 63 5B... .c[
 EQUS "J7dJ"                                                          ; 310F: 4A 37 64... J7d
 EQUB &1E, &76, &EB, &73, &9E, &77, &93, &9F, &0D, &63, &8B, &5A, &F5 ; 3113: 1E 76 EB... .v.
 EQUB &7B, &D6, &B5, &5B, &4A, &8B, &7C, &BD, &0E, &AB, &93, &37, &17 ; 3120: 7B D6 B5... {..
 EQUB &54, &BD                                                        ; 312D: 54 BD       T.
 EQUS "Ekx7"                                                          ; 312F: 45 6B 78... Ekx
 EQUB &17, &54, &AB, &8B, &B5                                         ; 3133: 17 54 AB... .T.
 EQUS "[J["                                                           ; 3138: 5B 4A 5B    [J[
 EQUB &DF                                                             ; 313B: DF          .
 EQUS "J7\J"                                                          ; 313C: 4A 37 5C... J7\
 EQUB &9D, &3A, &5B, &DF                                              ; 3140: 9D 3A 5B... .:[
 EQUS "J7dJ"                                                          ; 3144: 4A 37 64... J7d
 EQUB &F6, &FB, &4A, &F5, &16, &4A, &DE, &45, &8B, &7A, &B3, &F7,   4 ; 3148: F6 FB 4A... ..J
 EQUB &4A, &DE, &0F, &F6, &E1, &4A, &DF, &76, &E3, &31, &32, &84, &63 ; 3155: 4A DE 0F... J..
 EQUB &B3, &FF, &0E, &DD, &63, &5B, &DF, &4A, &37,   5, &4A, &93, &9F ; 3162: B3 FF 0E... ...
 EQUB &0D, &63, &8B, &5C, &1E, &77, &EB, &7C, &9E, &76, &B5,   4, &4A ; 316F: 0D 63 8B... .c.
 EQUB &8B, &71, &F5, &7B, &D6, &BD, &0E, &AB, &93, &37, &17, &54, &BD ; 317C: 8B 71 F5... .q.
 EQUS "Ekx7"                                                          ; 3189: 45 6B 78... Ekx
 EQUB &17, &54, &AB, &96, &B5,   4, &4A, &5B, &DF, &4A, &37,   5, &4A ; 318D: 17 54 AB... .T.
 EQUB &9D, &3A, &5B, &DF, &4A, &37,   8, &4A, &EB, &5D, &33, &DE, &45 ; 319A: 9D 3A 5B... .:[
 EQUB &8B, &7F, &D2, &57, &AB, &6E, &FE,   4, &DE, &3A, &AB, &7F, &D2 ; 31A7: 8B 7F D2... ...
 EQUB &F5, &AB                                                        ; 31B4: F5 AB       ..
 EQUS "pk~"                                                           ; 31B6: 70 6B 7E    pk~
 EQUB &DB, &7B, &37, &BB, &4A, &DB, &84, &D2, &F7, &F6, &64, &4A, &F6 ; 31B9: DB 7B 37... .{7
 EQUB   5, &4A, &13, &1B, &F7, &89, &4A, &DB, &73, &D6,   6           ; 31C6: 05 4A 13... .J.
 EQUS "w1116"                                                         ; 31D1: 77 31 31... w11
 EQUB   4, &77, &11, &55,   0, &77, &55,   7, &77, &55,   6, &77, &55 ; 31D6: 04 77 11... .w.
 EQUB   5, &77, &55,   4, &77, &F3, &AB, &9F, &D7, &89, &4A, &D6,   4 ; 31E3: 05 77 55... .wU
 EQUB &77, &1B, &7B, &63, &12, &4B, &B2, &4B, &AB, &79, &D2, &34, &57 ; 31F0: 77 1B 7B... w.{
 EQUB &1B                                                             ; 31FD: 1B          .
 EQUS "wKx7?"                                                         ; 31FE: 77 4B 78... wKx
 EQUB &D1, &33, &F6                                                   ; 3203: D1 33 F6    .3.
 EQUS "kwR"                                                           ; 3206: 6B 77 52    kwR
 EQUB &BB                                                             ; 3209: BB          .
 EQUS "ktqq"                                                          ; 320A: 6B 74 71... ktq
 EQUB &13, &52, &64, &CB, &7F, &F6, &32, &77, &1B, &F6, &31, &77, &1B ; 320E: 13 52 64... .Rd
 EQUB &F1, &33, &E3, &33, &DB, &77, &D9, &6B, &D2, &71, &5B, &8A, &84 ; 321B: F1 33 E3... .3.
 EQUB &D6, &31, &77, &FE, &5D, &D9, &7C, &C6, &15, &77, &A6, &4D, &74 ; 3228: D6 31 77... .1w
 EQUB &CB, &78, &5B, &D9                                              ; 3235: CB 78 5B... .x[
 EQUS "Jekw"                                                          ; 3239: 4A 65 6B... Jek
 EQUB &D6, &32, &77, &FE, &5F, &D2, &7F, &FE                          ; 323D: D6 32 77... .2w
 EQUS "nekwQekwQRx"                                                   ; 3245: 6E 65 6B... nek
 EQUB &D3, &C2, 5                                                     ; 3250: D3 C2 05    ...
 EQUS "I3["                                                           ; 3253: 49 33 5B    I3[
 EQUB &D3, &50, &13, &EA, &25, &9D, &5F, &BD, &6E, &AB, &9E, &9D, &5D ; 3256: D3 50 13... .P.
 EQUB &B1, &4B, &72, &AB, &A9, &D2, &7B, &F6, &6B, &77, &8B, &B0, &D6 ; 3263: B1 4B 72... .Kr
 EQUS "2wc"                                                           ; 3270: 32 77 63    2wc
 EQUB &12, &7F, &F6, &32, &77, &13, &D3, &13, &D1, &13, &1B           ; 3273: 12 7F F6... ...
 EQUS "[\SR"                                                          ; 327E: 5B 5C 53... [\S
 EQUB &F6, &BE, &49, &D2, &FB, &F6, &84, &72, &D2, &9B, &F6, &44, &71 ; 3282: F6 BE 49... ..I
 EQUB &D2, &79, &F6,   4, &72, &43, &15, &30, &77, &D2                ; 328F: D2 79 F6... .y.
 EQUS "{[YPW"                                                         ; 3299: 7B 5B 59... {[Y
 EQUB &BE                                                             ; 329E: BE          .
 EQUS "Ikr["                                                          ; 329F: 49 6B 72... Ikr
 EQUB &CC, &48, &D9, &78, &D2, &7B, &8B, &6A, &D9, &7B, &C6, &BD, &49 ; 32A3: CC 48 D9... .H.
 EQUB &5B, &7F, &49, &93, &9B, &74, &EB, &8E, &D9, &7A, &D2, &7E, &DB ; 32B0: 5B 7F 49... [.I
 EQUB &7A, &5B, &D0                                                   ; 32BD: 7A 5B D0    z[.
 EQUS "h50w"                                                          ; 32C0: 68 35 30... h50
 EQUB &1B, &7B, &F3, &AE                                              ; 32C4: 1B 7B F3... .{.
 EQUS "/3>"                                                           ; 32C8: 2F 33 3E    /3>
 EQUB &FB, &BC                                                        ; 32CB: FB BC       ..
 EQUS "[(>5/)", '"', "["                                              ; 32CD: 5B 28 3E... [(>
 EQUB &FE, &0F, &5B, &39, &FD, &DB, &7C, &D2, &5B, &E2, &8B, &77, &F3 ; 32D5: FE 0F 5B... ..[
 EQUB &6B, &81                                                        ; 32E2: 6B 81       k.
 EQUS "[BH"                                                           ; 32E4: 5B 42 48    [BH
 EQUB &DB                                                             ; 32E7: DB          .
 EQUS "{[W"                                                           ; 32E8: 7B 5B 57    {[W
 EQUB &FD, &B2, &76, &8B, &33, &B2, &4B, &EB, &8E, &B2,   4, &EB, &62 ; 32EB: FD B2 76... ..v
 EQUB &AB, &94, &F3, &4B, &91, &D9, &7B, &C6, &8A, &77, &E6, &8B, &77 ; 32F8: AB 94 F3... ...
 EQUB &93, &9B, &7C, &AB, &8E, &D2, &5B, &F6, &8C, &77, &AB, &5A, &B2 ; 3305: 93 9B 7C... ..|
 EQUB &41, &CB, &AF, &BF, &0F, &AB, &73, &D2, &7C, &5B, &95, &84, &37 ; 3312: 41 CB AF... A..
 EQUB &92, &49, &B3, &33, &D9, &7D, &C6, &8B, &77, &E6, &8A, &77, &B1 ; 331F: 92 49 B3... .I.
 EQUB &6B, &8C, &13, &F6, &8B                                         ; 332C: 6B 8C 13... k..
 EQUS "w[BH7"                                                         ; 3331: 77 5B 42... w[B
 EQUB &92, &49, &1B, &43, &15, &74, &77, &DD, &0F, &B1, &C6, &8B, &77 ; 3336: 92 49 1B... .I.
 EQUB &5B, &8D, &4A, &B1, &6B, &8C, &DD, &0F, &D2, &73, &5B, &8D, &4A ; 3343: 5B 8D 4A... [.J
 EQUB &B1, &AB, &81                                                   ; 3350: B1 AB 81    ...
 EQUS "5tw"                                                           ; 3353: 35 74 77    5tw
 EQUB &1B, &DB, &7B, &D9, &7B, &5B, &0F, &48, &FE, &0F, &B3, &5B, &0F ; 3356: 1B DB 7B... ..{
 EQUS "Hqqqq~"                                                        ; 3363: 48 71 71... Hqq
 EQUB &0F, &E6, &8B, &77, &93, &B3, &BB, &73, &AB, &93, &1B, &C2, &8B ; 3369: 0F E6 8B... ...
 EQUB &77, &BB, &7F, &EB, &7C, &33, &D2, &84, &E2, &8B, &77, &13, &B2 ; 3376: 77 BB 7F... w..
 EQUB &5B, &AB, &79, &D2, &4B, &43, &92, &4B, &1B                     ; 3383: 5B AB 79... [.y
 EQUS "31111["                                                        ; 338C: 33 31 31... 311
 EQUB &88, &4A, &13                                                   ; 3392: 88 4A 13    .J.
 EQUS "Rt7"                                                           ; 3395: 52 74 37    Rt7
 EQUB &88, &4A, &5B, &B1                                              ; 3398: 88 4A 5B... .J[
 EQUS "J3Rt"                                                          ; 339C: 4A 33 52... J3R
 EQUB &B2, &71, &EB, &79, &92, &7D, &F6, &CD, &48, &13, &52, &8B, &B2 ; 33A0: B2 71 EB... .q.
 EQUB &DB, &EB, &79, &92, &1B, &76, &CD, &48, &1B, &7B, &D2, &FB, &F6 ; 33AD: DB EB 79... ..y
 EQUB &1B, &77, &5B, &7F, &49, &D2, &BC, &5B, &7F, &49, &35, &9D, &77 ; 33BA: 1B 77 5B... .w[
 EQUB &D5, &9D, &77, &5B, &E1, &48, &9B, &7F, &CB, &78, &5B, &F7, &48 ; 33C7: D5 9D 77... ..w
 EQUB &B1, &6B, &88, &F5, &9D, &77, &5B, &B1, &4A, &35, &1B, &77, &1B ; 33D4: B1 6B 88... .k.
 EQUB &D6, &85, &77, &5B, &F7, &48, &D6, &86, &77, &37, &F7, &48, &F7 ; 33E1: D6 85 77... ..w
 EQUB   7, &77, &F5,   0, &77, &F7, &85, &77, &F5, &86, &77, &F7, &29 ; 33EE: 07 77 F5... .w.
 EQUB &77, &E3, &AB, &74, &F1, &F6                                    ; 33FB: 77 E3 AB... w..
 EQUS ")w1111c"                                                       ; 3401: 29 77 31... )w1
 EQUB &12, &7A, &B2, &72, &EB, &79, &D2, &73, &F6, &7C, &77, &1B, &B2 ; 3408: 12 7A B2... .z.
 EQUB &B3, &CB, &78, &37, &11, &D1, &92, &B3, &D1, &E3                ; 3415: B3 CB 78... ..x
 EQUS "3[l"                                                           ; 341F: 33 5B 6C    3[l
 EQUB &FD, &13, &D3, &1B, &D6, &85                                    ; 3422: FD 13 D3... ...
 EQUS "w1111c"                                                        ; 3428: 77 31 31... w11
 EQUB &12, &79, &FE, &0F, &5B, &B1, &4A, &DB                          ; 342E: 12 79 FE... .y.
 EQUS "|qs"                                                           ; 3436: 7C 71 73    |qs
 EQUB &8B, &7D, &DB, &84, &B3, &71, &EB, &87, &E3, &53, &EB, &79, &32 ; 3439: 8B 7D DB... .}.
 EQUB &84, &63, &1E, &0F, &B2, &73, &CB, &9F, &12, &7A, &1B, &5B, &B1 ; 3446: 84 63 1E... .c.
 EQUS "J3R|"                                                          ; 3453: 4A 33 52... J3R
 EQUB &FE, &0F, &13                                                   ; 3457: FE 0F 13    ...
 EQUS "11Re1"                                                         ; 345A: 31 31 52... 11R
 EQUB &1E, &0F, &1B, &D2, &7B, &D5, &71, &77, &8B, &7D, &63, &12, &7A ; 345F: 1E 0F 1B... ...
 EQUB &B1, &AB, &81, &1B                                              ; 346C: B1 AB 81... ...
 EQUS "qqq"                                                           ; 3470: 71 71 71    qqq
 EQUB &12, &7B, &D1, &D2, &7C, &DB, &D7, &37, &8A, &84, &D6, &9F      ; 3473: 12 7B D1... .{.
 EQUS "wKM"                                                           ; 347F: 77 4B 4D    wKM
 EQUB &D6, &C2, &4F, &D5, &90, &77, &8B, &70, &B1, &AB, &50, &B2,   3 ; 3482: D6 C2 4F... ..O
 EQUB &CB, &71, &12, &73, &AB, &7D, &B2, &7B, &8B, &79, &92, &73, &D5 ; 348F: CB 71 12... .q.
 EQUB &A4, &77, &9B, &79, &CB, &A0, &F6, &C2                          ; 349C: A4 77 9B... .w.
 EQUS "O111"                                                          ; 34A4: 4F 31 31... O11
 EQUB &F6, &63, &AF, &D2, &77, &F6, &A4, &77, &D2, &7E, &5B, &0B, &4F ; 34A8: F6 63 AF... .c.
 EQUB &37,   6, &4F, &1B,   3, &D6, &90                               ; 34B5: 37 06 4F... 7.O
 EQUS "wKe"                                                           ; 34BC: 77 4B 65    wKe
 EQUB &B2, &79, &AB, &61, &15, 9, &77, &D2                            ; 34BF: B2 79 AB... .y.
 EQUS "s[Dm[gN"                                                       ; 34C7: 73 5B 44... s[D
 EQUB &D6, &90, &77, &B2, &78, &AB, &82, &D2                          ; 34CE: D6 90 77... ..w
 EQUS "{[Dm5"                                                         ; 34D6: 7B 5B 44... {[D
 EQUB 9, &77, &1B, &D5, &9C                                           ; 34DB: 09 77 1B... .w.
 EQUS "wKC"                                                           ; 34E0: 77 4B 43    wKC
 EQUB &95, &9C, &77, &C6, &2B, &D0, &B2, &84, &8B, &50, &B2, &B3, &EB ; 34E3: 95 9C 77... ..w
 EQUB &71, &92, &B3, &71, &71, &F6, &0B, &77, &37, &A5, &4F, &F6, &67 ; 34F0: 71 92 B3... q..
 EQUB &D7, &D6, &0B, &77, &F6, &A4, &77, &D6, &63, &D7, &63, &12, &7A ; 34FD: D7 D6 0B... ...
 EQUB &B2, &78, &EB, &79, &D2, &7B, &F6, &63, &D7, &D2, &78, &37, &0B ; 350A: B2 78 EB... .x.
 EQUB &4F, &F6, &9C, &77, &1B, &D9                                    ; 3517: 4F F6 9C... O..
 EQUS "y[\N"                                                          ; 351D: 79 5B 5C... y[\
 EQUB &B1, &6B, &81, &1B, &D9, &7B, &D2, &6E, &37, &8F, &84, &D6, &A4 ; 3521: B1 6B 81... .k.
 EQUB &77, &AB, &57, &D6,   8, &77, &B2, &7F, &8B, &52, &B2, &78, &8B ; 352E: 77 AB 57... w.W
 EQUB &59, &B2, &7D, &AB, &66, &D7, &0F, &77, &BB, &47, &EB, &6D, &F7 ; 353B: 59 B2 7D... Y.}
 EQUB &4F, &D7, &D2, &7D, &5B, &0B, &4F, &5B, &B1                     ; 3548: 4F D7 D2... O..
 EQUS "JRxc"                                                          ; 3551: 4A 52 78... JRx
 EQUB &12, &7A, &F6, &A4, &77, &B5, &0F, &77, &1B, &37, &A5, &4F, &D2 ; 3555: 12 7A F6... .z.
 EQUB &49, &F6, &A4, &77, &D2, &7F, &5B, &0B, &4F, &1B, &C2, &D2, &F8 ; 3562: 49 F6 A4... I..
 EQUB &5B, &38, &FD, &5B, &52, &FD, &D2, &FB, &5B, &10, &E1, &35, &87 ; 356F: 5B 38 FD... [8.
 EQUS "w[gN"                                                          ; 357C: 77 5B 67... w[g
 EQUB &D6, &1F                                                        ; 3580: D6 1F       ..
 EQUS "wkx7lk"                                                        ; 3582: 77 6B 78... wkx
 EQUB &D6                                                             ; 3588: D6          .
 EQUS "5wK"                                                           ; 3589: 35 77 4B    5wK
 EQUB &1C, &D2                                                        ; 358C: 1C D2       ..
 EQUS "}[8"                                                           ; 358E: 7D 5B 38    }[8
 EQUB &FD, &D2, &7B, &FE, &2E, &FE, &73, &F6, &B2, &77, &F6, &24, &77 ; 3591: FD D2 7B... ..{
 EQUB &F6, &7F, &77, &F6, &6E, &AB, &DE, &70, &FE, &15, &57, &A5      ; 359E: F6 7F 77... ..w
 EQUS "wks"                                                           ; 35AA: 77 6B 73    wks
 EQUB &0B, &2F, &5B, &EB, &6B, &37, &B2, &4E, &D6                     ; 35AD: 0B 2F 5B... ./[
 EQUS "*wK}[ _[{L["                                                   ; 35B6: 2A 77 4B... *wK
 EQUB &EB                                                             ; 35C1: EB          .
 EQUS "k[^][s"                                                        ; 35C2: 6B 5B 5E... k[^
 EQUB &EE, &5B, &B7, &E3, &D2, &62, &FE, &2E, &D2, &79, &5B, &E8      ; 35C8: EE 5B B7... .[.
 EQUS "R[WN"                                                          ; 35D4: 52 5B 57... R[W
 EQUB &D6, &9C, &77, &6B, &83, &D2, &F8, &5B, &38, &FD, &D6, &A5      ; 35D8: D6 9C 77... ..w
 EQUS "wk-"                                                           ; 35E4: 77 6B 2D    wk-
 EQUB &F6, &35, &77, &D2, &7D, &F6, 8, &77, &D2, &7E, &5B, &CA, &FC   ; 35E7: F6 35 77... .5w
 EQUS "[6j"                                                           ; 35F4: 5B 36 6A    [6j
 EQUB &D7, &85, &77, &D5, &86, &77, &5B, &96, &48, &37, &17, &6B, &D2 ; 35F7: D7 85 77... ..w
 EQUS "}[8"                                                           ; 3604: 7D 5B 38    }[8
 EQUB &FD, &D9, &78, &D2, &7B, &F6,   8, &77, &E6,   7, &77, &B1, &6B ; 3607: FD D9 78... ..x
 EQUB &81, &5B,   7, &6A, &5B, &FC, &61, &D2, &FC, &5B, &38, &FD, &D2 ; 3614: 81 5B 07... .[.
 EQUB &71, &F6, &A4, &77, &D2, &39, &5B, &F4, &F3                     ; 3621: 71 F6 A4... q..
 EQUS "[WN"                                                           ; 362A: 5B 57 4E    [WN
 EQUB &D6, &9C, &77, &6B, &83, &D9                                    ; 362D: D6 9C 77... ..w
 EQUS "}[l"                                                           ; 3633: 7D 5B 6C    }[l
 EQUB &FD, &5B, &52, &FD                                              ; 3636: FD 5B 52... .[R
 EQUS "7lk["                                                          ; 363A: 37 6C 6B... 7lk
 EQUB   7, &69, &EB, &78, &37, 6, &4E, &DE, &72, &FE, &73, &D2, &7B   ; 363E: 07 69 EB... .i.
 EQUB &F6, &AA, &77, &F6                                              ; 364B: F6 AA 77... ..w
 EQUS "ewW$wK"                                                        ; 364F: 65 77 57... ewW
 EQUB &7F, &43, &15                                                   ; 3655: 7F 43 15    .C.
 EQUS "`w["                                                           ; 3658: 60 77 5B    `w[
 EQUB &CC                                                             ; 365B: CC          .
 EQUS "k5`w"                                                          ; 365C: 6B 35 60... k5`
 EQUB &D6, &AA, &77, &F6, &BA, &77, &8B, &AE, &D6, &A3                ; 3660: D6 AA 77... ..w
 EQUS "wkh["                                                          ; 366A: 77 6B 68... wkh
 EQUB &BB, &ED, &5B, &7D, &CB, &D6, &9E                               ; 366E: BB ED 5B... ..[
 EQUS "wKx[wh"                                                        ; 3675: 77 4B 78... wKx
 EQUB &D2, &7B, &F6, &A3, &77, &D6, &BA, &77, &AB, &98, &8B, &CD, &7B ; 367B: D2 7B F6... .{.
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 3688: 84 84 7B... ..{
 EQUB &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84 ; 3695: 84 7B 7B... .{{
 EQUB &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B ; 36A2: 7B 7B 84... {{.
 EQUB &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B ; 36AF: 7B 84 84... {..
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 36BC: 84 84 7B... ..{
 EQUB &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84 ; 36C9: 84 7B 7B... .{{
 EQUB &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B ; 36D6: 7B 7B 84... {{.
 EQUB &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B ; 36E3: 7B 84 84... {..
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 36F0: 84 84 7B... ..{
 EQUB &C4, &7B, &7B, &DD, &15, &C6, &7B, &72, &FE, &78, &C6, &FB, &72 ; 36FD: C4 7B 7B... .{{
 EQUB &FE, &66, &D2, &64, &FE, &5D, &D2, &64, &FE                     ; 370A: FE 66 D2... .f.
 EQUS "_[WN"                                                          ; 3713: 5F 5B 57... _[W
 EQUB &D2, &FB, &FE, &FB, &FE, &F9, &63, &DE, &5F, &9E, &78, &FE, &FD ; 3717: D2 FB FE... ...
 EQUB &6B, &70, &D2, &7B, &43, &9E, &FB, &FE, &FB, &D2, &7B, &9E, &FD ; 3724: 6B 70 D2... kp.
 EQUB &FE, &F8, &63, &DE, &5D, &9E, &66, &FE, &F3, &6B, &70, &D2, &7B ; 3731: FE F8 63... ..c
 EQUB &43, &9E, &F9, &FE, &F9, &D2, &7B, &9E, &F3, &FE, &FE, &5B, &FC ; 373E: 43 9E F9... C..
 EQUB &E9, &DE                                                        ; 374B: E9 DE       ..
 EQUS "_qqqR"                                                         ; 374D: 5F 71 71... _qq
 EQUB &9B, &7E, &5D, &FE, &5A, &D3, &DE                               ; 3752: 9B 7E 5D... .~]
 EQUS "_Rxc"                                                          ; 3759: 5F 52 78... _Rx
 EQUB &12, &7F, &FE, &24, &12, &C3, &FE, &D2, &12, &7F, &FE, &D0, &12 ; 375D: 12 7F FE... ...
 EQUB &7F, &FE, &D6, &12, &7F, &FE, &D4, &DE, &F1, &EA, &D3, &DE, &F0 ; 376A: 7F FE D6... ...
 EQUB &EA, &D1, &5B,   4, &E8, &CA, &25, &B2, &BB, &EB                ; 3777: EA D1 5B... ..[
 EQUS "kRD"                                                           ; 3781: 6B 52 44    kRD
 EQUB &D3, &C2, &7B, &7A, &B2, &3B, &CB, &8D, &C2                     ; 3784: D3 C2 7B... ..{
 EQUS ";r7"                                                           ; 378D: 3B 72 37    ;r7
 EQUB &ED                                                             ; 3790: ED          .
 EQUS "L1111"                                                         ; 3791: 4C 31 31... L11
 EQUB &FE, &0E, &DD, &15, &D2, &7B, &43, &86, &7B, &71, &FE, &FB, &DE ; 3796: FE 0E DD... ...
 EQUB &0E, &86, &3B, &72, &FE, &FD, &6B, &70, &D2, &7B, &43, &9E, &FB ; 37A3: 0E 86 3B... ..;
 EQUB &FE, &FB, &D2, &7B, &9E, &FD, &FE, &F8, &DE,   7, &FE, &F9, &DE ; 37B0: FE FB D2... ...
 EQUB   6, &FE, &FE, &D2, &7B, &FE, &F3, &5B, &FC, &E9, &DF, &5A, &DE ; 37BD: 06 FE FE... ...
 EQUB &F0, &73, &31, &1D, &F1, &31, &1D, &F1, &31, &1D, &F1, &31, &1D ; 37CA: F0 73 31... .s1
 EQUB &F1                                                             ; 37D7: F1          .
 EQUS "Skyr"                                                          ; 37D8: 53 6B 79... Sky
 EQUB &8B, &EA, &D5, &DE, &F1, &EA, &D7, &BD                          ; 37DC: 8B EA D5... ...
 EQUS "_Kx7lL"                                                        ; 37E4: 5F 4B 78... _Kx
 EQUB &BD                                                             ; 37EA: BD          .
 EQUS "]Kx7kL"                                                        ; 37EB: 5D 4B 78... ]Kx
 EQUB &1B, &FF, &5F, &FF, &74, &E3, &7E, &7E, &FE                     ; 37F1: 1B FF 5F... .._
 EQUS "Z_gKo"                                                         ; 37FA: 5A 5F 67... Z_g
 EQUB &0B, &7C, &DE, &5F, &DF                                         ; 37FF: 0B 7C DE... .|.
 EQUS "]7QC"                                                          ; 3804: 5D 37 51... ]7Q
 EQUB &D2, &64, &43, &9E, &5F, &D3, &DE                               ; 3808: D2 64 43... .dC
 EQUS "]7QC"                                                          ; 380F: 5D 37 51... ]7Q
 EQUB &0B, &75, &D2, &64, &43, &9E, &5D, &D3, &D2, &64, &43, &9E      ; 3813: 0B 75 D2... .u.
 EQUS "_7QC"                                                          ; 381F: 5F 37 51... _7Q
 EQUB &D2, &64, &43, &9E, &5D, &DF, &5F, &FF, &0F, &D1                ; 3823: D2 64 43... .dC
 EQUS "qqqR"                                                          ; 382D: 71 71 71... qqq
 EQUB &9B, &7E, &0F, &D3, &F1, &52, &78, &FE, &0F, &63, &12, &7F, &FE ; 3831: 9B 7E 0F... .~.
 EQUB &24, &12, &C3, &FE, &D2, &12, &7F, &FE, &D0, &12, &7F, &FE, &D6 ; 383E: 24 12 C3... $..
 EQUB &12, &7F, &FE, &D4, &DD, &5A, &CA, &D3, &43, &9E, &64, &E6, &DB ; 384B: 12 7F FE... ...
 EQUB &70, &CA, &D1, &9E, &C9, &E6, &7B, &D3, &CA, &D7, &43, &9E, &CB ; 3858: 70 CA D1... p..
 EQUB &E6, &FB, &71, &CA, &D5, &9E, &CA, &E6, &9B, &71, &CA, &25, &E6 ; 3865: E6 FB 71... ..q
 EQUB &FB, &7A, &B2, &BB, &CB, &69, &E3, &31, &D3, &5D, &0F, &C2, &FB ; 3872: FB 7A B2... .z.
 EQUB &45, &DF, &0F, &42, &A1, &5F, &AB, &78, &E6, &FB, &7A, &D2, &7B ; 387F: 45 DF 0F... E..
 EQUB &C7, &7B, &D3, &BF, &7C, &EB, &68, &AB, &71, &C7, &DB, &70, &BF ; 388C: C7 7B D3... .{.
 EQUB &53, &EB, &71, &C7, &7B, &D3, &11, &BF, &69, &EB, &79, &12, &7B ; 3899: 53 EB 71... S.q
 EQUB &DF, &74, &FE,   4, &D1, &63, &1B, &E6, &3B, &9A, &E6, &EB, &9A ; 38A6: DF 74 FE... .t.
 EQUB &E6, &9B, &9A, &E6, &4B, &99, &E6, &FB, &99, &E6, &AB, &99, &E6 ; 38B3: E6 9B 9A... ...
 EQUB &5B, &98, &E6, &0B, &98, &E6, &BB, &98, &E6, &6B, &9F, &E6, &1B ; 38C0: 5B 98 E6... [..
 EQUB &9F, &E6, &CB, &9F, &E6, &7B, &9E, &E6, &2B, &9E, &E6, &DB, &9E ; 38CD: 9F E6 CB... ...
 EQUB &E6, &8B, &9E, &E6, &3B, &9D, &E6, &EB, &9D, &E6, &9B, &9D, &E6 ; 38DA: E6 8B 9E... ...
 EQUB &4B, &9C, &E6, &FB, &9C, &E6, &AB, &9C, &E6, &5B, &93, &E6, &0B ; 38E7: 4B 9C E6... K..
 EQUB &93, &E6, &BB, &93, &E6, &6B, &92, &E6, &1B, &92, &E6, &CB, &92 ; 38F4: 93 E6 BB... ...
 EQUB &E6, &7B, &91, &E6, &2B, &91, &E6, &DB, &91, &E6, &8B, &91, &B1 ; 3901: E6 7B 91... .{.
 EQUB &B1, &6B, &E7, &1B, &E6, &3B, &9A, &E6, &FB, &99, &E6, &BB, &98 ; 390E: B1 6B E7... .k.
 EQUB &E6, &7B, &9E, &E6, &3B, &9D, &E6, &FB, &9C, &E6, &BB, &93, &E6 ; 391B: E6 7B 9E... .{.
 EQUB &7B, &91, &E6, &3B, &90, &E6, &FB, &97, &E6, &BB, &96, &E6, &7B ; 3928: 7B 91 E6... {..
 EQUB &94, &E6, &3B, &8B, &E6, &FB, &8A, &E6, &BB, &89, &E6, &7B, &8F ; 3935: 94 E6 3B... ..;
 EQUB &E6, &3B, &8E, &E6, &FB, &8D, &E6, &BB, &8C, &E6, &7B, &82, &E6 ; 3942: E6 3B 8E... .;.
 EQUB &3B, &81, &E6, &FB, &80, &E6, &BB, &87, &E6, &7B, &85, &B1, &B1 ; 394F: 3B 81 E6... ;..
 EQUB &6B, &CF, &1B, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B ; 395C: 6B CF 1B... k..
 EQUB &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B ; 3969: 7B 84 84... {..
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 3976: 84 84 7B... ..{
 EQUB &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84 ; 3983: 84 7B 7B... .{{
 EQUB &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B ; 3990: 7B 7B 84... {{.
 EQUB &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B ; 399D: 7B 84 84... {..
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 39AA: 84 84 7B... ..{
 EQUB &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84 ; 39B7: 84 7B 7B... .{{
 EQUB &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B ; 39C4: 7B 7B 84... {{.
 EQUB &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B ; 39D1: 7B 84 84... {..
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 39DE: 84 84 7B... ..{
 EQUB &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84 ; 39EB: 84 7B 7B... .{{
 EQUB &7B, &7B, &84, &84, &7B, &3B, &84, &84, &3B, &FB, &BB           ; 39F8: 7B 7B 84... {{.
 EQUS "{;{;"                                                          ; 3A03: 7B 3B 7B... {;{
 EQUB &FB, &BB                                                        ; 3A07: FB BB       ..
 EQUS "{;{;"                                                          ; 3A09: 7B 3B 7B... {;{
 EQUB &FB, &BB                                                        ; 3A0D: FB BB       ..
 EQUS "{;{;"                                                          ; 3A0F: 7B 3B 7B... {;{
 EQUB &FB, &BB                                                        ; 3A13: FB BB       ..
 EQUS "{;;{"                                                          ; 3A15: 7B 3B 3B... {;;
 EQUB &84, &84, &84, &84, &84, &84, &84                               ; 3A19: 84 84 84... ...
 EQUS ":98>=32106-+*)(&%#", '"', "!"                                  ; 3A20: 3A 39 38... :98
 EQUB &18, &1E, &1D, &1A                                              ; 3A34: 18 1E 1D... ...
 EQUS ";{{{{{{{{{{{s{{{{s{{{{s{{{{s{{{{["                             ; 3A38: 3B 7B 7B... ;{{
 EQUB &84, &84, &84, &84, &84, &84, &84                               ; 3A59: 84 84 84... ...
 EQUS "{S+"                                                           ; 3A60: 7B 53 2B    {S+
 EQUB 3, &DB, &B3                                                     ; 3A63: 03 DB B3    ...
 EQUS "{S+"                                                           ; 3A66: 7B 53 2B    {S+
 EQUB 3, &DB, &B3                                                     ; 3A69: 03 DB B3    ...
 EQUS "{S+"                                                           ; 3A6C: 7B 53 2B    {S+
 EQUB 3, &DB, &B3                                                     ; 3A6F: 03 DB B3    ...
 EQUS "{S+"                                                           ; 3A72: 7B 53 2B    {S+
 EQUB 3, &DB, &B3                                                     ; 3A75: 03 DB B3    ...
 EQUS "S{{{s{{{"                                                      ; 3A78: 53 7B 7B... S{{
 EQUB &85, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84 ; 3A80: 85 84 84... ...
 EQUB &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84 ; 3A8D: 84 84 84... ...
 EQUB &84, &84, &84, &84, &84, &84                                    ; 3A9A: 84 84 84... ...
 EQUS "{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{"                              ; 3AA0: 7B 7B 7B... {{{
 EQUB &84, &84, &84, &84, &84,   5, &84, &84, &84, &84, &84, &84, &84 ; 3AC0: 84 84 84... ...
 EQUB &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84, &84 ; 3ACD: 84 84 84... ...
 EQUB &84, &84, &84, &84, &84, &84                                    ; 3ADA: 84 84 84... ...
 EQUS "{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{k{R*"                           ; 3AE0: 7B 7B 7B... {{{
 EQUB   1, &D8, &B7, &8F, &66, &3D, &14, &EC, &BB, &92, &6A, &41, &19 ; 3B03: 01 D8 B7... ...
 EQUB &F0, &CF, &A7                                                   ; 3B10: F0 CF A7    ...
 EQUS "~V-"                                                           ; 3B13: 7E 56 2D    ~V-
 EQUB   5, &DC, &B4, &8C, &5B, &33, &0B, &E2, &BA, &92, &6A, &42, &1A ; 3B16: 05 DC B4... ...
 EQUB &F2, &CA, &A2                                                   ; 3B23: F2 CA A2    ...
 EQUS "zR*"                                                           ; 3B26: 7A 52 2A    zR*
 EQUB 3, &DB, &B3, &94, &6C, &45, &1D, &F6, &CE, &A7                  ; 3B29: 03 DB B3... ...
 EQUS "xQ*"                                                           ; 3B33: 78 51 2A    xQ*
 EQUB   3, &E4, &BD, &96, &6F, &40, &1A, &F3, &D5, &AE, &80, &59, &33 ; 3B36: 03 E4 BD... ...
 EQUB &15, &EF, &C1, &9B                                              ; 3B43: 15 EF C1... ...
 EQUS "}W*"                                                           ; 3B47: 7D 57 2A    }W*
 EQUB &0C, &E6, &B9, &9C                                              ; 3B4A: 0C E6 B9... ...
 EQUS "vI,"                                                           ; 3B4E: 76 49 2C    vI,
 EQUB 7, &DA, &BD, &90                                                ; 3B51: 07 DA BD... ...
 EQUS "kO", '"'                                                       ; 3B55: 6B 4F 22    kO"
 EQUB 6, &D9, &BD, &91                                                ; 3B58: 06 D9 BD... ...
 EQUS "tH-"                                                           ; 3B5C: 74 48 2D    tH-
 EQUB 1, &E5, &B9, &9E                                                ; 3B5F: 01 E5 B9... ...
 EQUS "rW+"                                                           ; 3B63: 72 57 2B    rW+
 EQUB 8, &ED, &C2, &A7, &84, &5A, &3F, &1C, &F2, &D0, &B5, &8B        ; 3B66: 08 ED C2... ...
 EQUS "iO-"                                                           ; 3B72: 69 4F 2D    iO-
 EQUB &0C, &E2, &C0, &A7, &86, &64, &3B, &1A, &F9, &D8, &B8, &9F      ; 3B75: 0C E2 C0... ...
 EQUS "~^>"                                                           ; 3B81: 7E 5E 3E    ~^>
 EQUB &1D, &FD, &DD, &BD, &9D                                         ; 3B84: 1D FD DD... ...
 EQUS "~^?"                                                           ; 3B89: 7E 5E 3F    ~^?
 EQUB &1F, &F8, &D9, &BA, &9B, &84                                    ; 3B8C: 1F F8 D9... ...
 EQUS "eF "                                                           ; 3B92: 65 46 20    eF
 EQUB 1, &E3, &CC, &AE, &88                                           ; 3B95: 01 E3 CC... ...
 EQUS "jT7"                                                           ; 3B9A: 6A 54 37    jT7
 EQUB &11, &F3, &DE, &B9, &9B, &86                                    ; 3B9D: 11 F3 DE... ...
 EQUS "aL/"                                                           ; 3BA3: 61 4C 2F    aL/
 EQUB &0B, &F6, &D1, &BD, &99, &85                                    ; 3BA6: 0B F6 D1... ...
 EQUS "`L("                                                           ; 3BAC: 60 4C 28    `L(
 EQUB &15, &F1, &DD, &BA, &A6, &83                                    ; 3BAF: 15 F1 DD... ...
 EQUS "hU2"                                                           ; 3BB5: 68 55 32    hU2
 EQUB &1F, 4, &E1, &CF, &B4, &92, &7F                                 ; 3BB8: 1F 04 E1... ...
 EQUS "eC)"                                                           ; 3BBF: 65 43 29    eC)
 EQUB &17, &FD, &E4, &C2, &A8, &97                                    ; 3BC2: 17 FD E4... ...
 EQUS "~dC*"                                                          ; 3BC8: 7E 64 43... ~dC
 EQUB &11, &F8, &E7, &CF, &B6, &9E, &85                               ; 3BCC: 11 F8 E7... ...
 EQUS "mU=%"                                                          ; 3BD3: 6D 55 3D... mU=
 EQUB &0D, &F5, &DD, &C5, &AE, &96, &7F                               ; 3BD7: 0D F5 DD... ...
 EQUS "`H1"                                                           ; 3BDE: 60 48 31    `H1
 EQUB &1A, 3, &F5, &DE, &C7, &A8, &92, &84                            ; 3BE1: 1A 03 F5... ...
 EQUS "mW9#"                                                          ; 3BE9: 6D 57 39... mW9
 EQUB &15, &FF, &E1, &CB, &BE, &A0, &8B                               ; 3BED: 15 FF E1... ...
 EQUS "}`K>!"                                                         ; 3BF4: 7D 60 4B... }`K
 EQUB &14, &FF, &E2, &D5, &B8, &AC, &97                               ; 3BF9: 14 FF E2... ...
 EQUS "{{{{{{{{zzzzzzyyyyyyxxxxxxx"                                   ; 3C00: 7B 7B 7B... {{{
 EQUB &7F, &7F, &7F, &7F, &7F, &7F                                    ; 3C1B: 7F 7F 7F... ...
 EQUS "~~~~~~}}}}}}}||||||sssssssrrrrrrrqqqqqqpppppppwwwwwwwvvvvvv"   ; 3C21: 7E 7E 7E... ~~~
 EQUS "vuuuuuuuttttttttkkkkkkkjjjjjjjjiiiiiiihhhhhhhhooooooooonnnn"   ; 3C5C: 76 75 75... vuu
 EQUS "nnnnmmmmmmmmmlllllllllcccccccccbbbbbbbbbaaaaaaaaaa`````````"   ; 3C97: 6E 6E 6E... nnn
 EQUS "``ggggggggggffffffffffffeeeeeeeeeeedddddddddddd[{y"            ; 3CD2: 60 60 67... ``g
 EQUB &7F                                                             ; 3D04: 7F          .
 EQUS "}sqwukiomcage[Y_]SQWUKIHNLB@FD:8><2175+)/-,", '"', " &$"       ; 3D05: 7D 73 71... }sq
 EQUB &1B, &19, &1F, &1D, &13, &12, &10, &16, &14, &0B,   9, &0F, &0E ; 3D34: 1B 19 1F... ...
 EQUB &0C,   2,   0,   7,   5, &FB, &FA, &F8, &FF, &FD, &F3, &F2, &F0 ; 3D41: 0C 02 00... ...
 EQUB &F6, &F5, &EB, &EA, &E8, &EF, &ED, &EC, &E2, &E0, &E7, &E5, &E4 ; 3D4E: F6 F5 EB... ...
 EQUB &DA, &D9, &D8, &DE, &DD, &D3, &D2, &D0, &D7, &D6, &D4, &CB, &C9 ; 3D5B: DA D9 D8... ...
 EQUB &C8, &CF, &CD, &CC, &C3, &C1, &C0, &C7, &C5, &C4, &BB, &B9, &B8 ; 3D68: C8 CF CD... ...
 EQUB &BF, &BE, &BC, &B3, &B2, &B1, &B7, &B6, &B5, &B4, &AA, &A9, &A8 ; 3D75: BF BE BC... ...
 EQUB &AF, &3B, &FB, &BB, &7B, &3B, &FB, &BB, &7B, &3B, &FB, &BB, &7B ; 3D82: AF 3B FB... .;.
 EQUB &3B, &FB, &BB, &7B, &3B, &FB, &BB, &7B, &3B, &FB, &BB           ; 3D8F: 3B FB BB... ;..
 EQUS "{{;"                                                           ; 3D9A: 7B 7B 3B    {{;
 EQUB &FB, &BB, &7B, &3B, &FB, &BB, &7B, &3B, &FB, &BB, &7B, &3B, &FB ; 3D9D: FB BB 7B... ..{
 EQUB &BB, &7B, &3B, &FB, &BB, &7B, &3B, &FB, &BB, &7B, &7B, &9A, &99 ; 3DAA: BB 7B 3B... .{;
 EQUB &98, &9E, &9D, &9C, &93, &91, &90, &97, &96, &94, &8B, &8A, &89 ; 3DB7: 98 9E 9D... ...
 EQUB &8F, &8E, &8D, &8C, &82, &81, &80, &87, &85, &9B, &9A, &99, &98 ; 3DC4: 8F 8E 8D... ...
 EQUB &9E, &9D, &9C, &93, &91, &90, &97, &96, &94, &8B, &8A, &89, &8F ; 3DD1: 9E 9D 9C... ...
 EQUB &8E, &8D, &8C, &82, &81, &80, &87, &85, &9B                     ; 3DDE: 8E 8D 8C... ...
 EQUS "{{{{{{{{{{{{{{{{{{{{{{{{s{{{{n~z{Qqy{Dtx{;k"                   ; 3DE7: 7B 7B 7B... {{{
 EQUB &7F                                                             ; 3E12: 7F          .
 EQUS "z.n~z"                                                         ; 3E13: 7A 2E 6E... z.n
 EQUB &11                                                             ; 3E18: 11          .
 EQUS "a}z"                                                           ; 3E19: 61 7D 7A    a}z
 EQUB 4                                                               ; 3E1C: 04          .
 EQUS "d|z"                                                           ; 3E1D: 64 7C 7A    d|z
 EQUB &FB                                                             ; 3E20: FB          .
 EQUS "[sy"                                                           ; 3E21: 5B 73 79    [sy
 EQUB &EE                                                             ; 3E24: EE          .
 EQUS "^ry"                                                           ; 3E25: 5E 72 79    ^ry
 EQUB &D1                                                             ; 3E28: D1          .
 EQUS "Qqy"                                                           ; 3E29: 51 71 79    Qqy
 EQUB &C4                                                             ; 3E2C: C4          .
 EQUS "Tpy"                                                           ; 3E2D: 54 70 79    Tpy
 EQUB &BB                                                             ; 3E30: BB          .
 EQUS "Kwx"                                                           ; 3E31: 4B 77 78    Kwx
 EQUB &AE                                                             ; 3E34: AE          .
 EQUS "Nvx"                                                           ; 3E35: 4E 76 78    Nvx
 EQUB &91                                                             ; 3E38: 91          .
 EQUS "Aux"                                                           ; 3E39: 41 75 78    Aux
 EQUB &84                                                             ; 3E3C: 84          .
 EQUS "Dtx{{{{{;+/{"                                                  ; 3E3D: 44 74 78... Dtx
 EQUB &FB, &DB, &D3, &7B, &BB, &8B, &87, &3B, &6B, &7F                ; 3E49: FB DB D3... ...
 EQUS "z;+/.;"                                                        ; 3E53: 7A 3B 2B... z;+
 EQUB &EB, &DF, &D2, &3B, &AB, &8F, &86, &FB                          ; 3E59: EB DF D2... ...
 EQUS "[sy"                                                           ; 3E61: 5B 73 79    [sy
 EQUB &FB, &1B, &23, &2D, &FB, &DB, &D3, &D1, &FB, &9B, &83, &85, &BB ; 3E64: FB 1B 23... ..#
 EQUS "Kwx"                                                           ; 3E71: 4B 77 78    Kwx
 EQUB &BB, &0B, &27, &2C, &BB, &CB, &D7, &D0, &BB, &8B, &87, &84, &CE ; 3E74: BB 0B 27... ..'
 EQUB &CD, &CC, &C3, &C2, &C1, &C7, &C6, &C5, &C4, &BB, &BA, &B9, &B8 ; 3E81: CD CC C3... ...
 EQUB &BF, &BE, &BD, &BC, &B3, &B2, &B1, &B0, &B7, &B6, &B5, &B4, &B4 ; 3E8E: BF BE BD... ...
 EQUB &AB, &AA, &A9, &A8, &AF, &AE, &AD, &AC, &AC, &A3, &A2, &A1, &A0 ; 3E9B: AB AA A9... ...
 EQUB &A7, &A7, &A6, &A5, &A4, &9B, &9B, &9A, &99, &98, &98, &9F, &9E ; 3EA8: A7 A7 A6... ...
 EQUB &9E, &9D, &9C, &9C, &93, &92, &92, &91, &90, &90, &97, &96, &96 ; 3EB5: 9E 9D 9C... ...
 EQUB &95, &95, &94, &94, &8B, &8A, &8A, &89, &89, &88, &88, &8F, &8F ; 3EC2: 95 95 94... ...
 EQUB &8E, &8E, &8E, &8D, &8D, &8C, &8C, &83, &83, &83, &82, &82, &82 ; 3ECF: 8E 8E 8E... ...
 EQUB &81, &81, &81, &80, &80, &80, &87, &87, &87, &87, &86, &86, &86 ; 3EDC: 81 81 81... ...
 EQUB &86, &85, &85, &85, &85, &85, &84, &84, &84, &84, &84, &84, &84 ; 3EE9: 86 85 85... ...
 EQUB &84, &84, &84, &84, &84, &84, &84, &84, &84, &84                ; 3EF6: 84 84 84... ...
.L3F00
 EQUB &5B, &7B, &F2, &43, &15, &87, &77,   3, &D2, &EE, &F6, &84, &84 ; 3F00: 5B 7B F2... [{.
 EQUB &D2, &8C, &F6, &85, &84, &23, &D9, &7B, &D2, &7B, &E6, &7B, &0B ; 3F0D: D2 8C F6... ...
 EQUB &B1, &AB, &81, &D2, &BB, &F6, &83,   4, &D2, &BA, &F6, &82,   4 ; 3F1A: B1 AB 81... ...
 EQUB &D2, &B9, &F6, &81,   4, &D2, &B8, &F6, &80,   4, &D2, &5B, &F6 ; 3F27: D2 B9 F6... ...
 EQUB &7A, &0B, &F6, &7C, &0B, &F6, &76, &0B, &F6, &68, &0B, &F6, &62 ; 3F34: 7A 0B F6... z..
 EQUB &0B, &F6, &64, &0B, &D2, &6B, &F6, &7F, &0B, &F6, &71, &0B, &F6 ; 3F41: 0B F6 64... ..d
 EQUB &6D, &0B, &F6, &67, &0B, &D2, &E2, &F6, &74, &0B, &D2, &E2, &F6 ; 3F4E: 6D 0B F6... m..
 EQUB &6B, &0B, &D2, &E3, &F6, &6A, &0B, &D2, &75, &F6, &6B, &AB, &D2 ; 3F5B: 6B 0B D2... k..
 EQUB &74, &F6, &67, &AB, &D2, &73, &F6, &79, &AB, &D2, &5B, &F6, &7F ; 3F68: 74 F6 67... t.g
 EQUB &AB, &D2, &43, &F6, &7D, &AB, &D2, &48, &F6, &78, &AB, &F6, &7E ; 3F75: AB D2 43... ..C
 EQUB &AB, &F6, &7C, &AB, &D2, &E1, &F6, &7A, &AB, &D2, &7A, &F6, &53 ; 3F82: AB F6 7C... ..|
 EQUB &AB, &F6, &52, &AB, &F6, &51, &AB, &D9, &7F, &D2, &7A, &E6,   0 ; 3F8F: AB F6 52... ..R
 EQUB &77, &B1, &6B, &81, &D9, &7B, &5B, &B1, &4A, &B1, &AB, &81, &5B ; 3F9C: 77 B1 6B... w.k
 EQUB &B1, &4A, &E6, &7B, &79, &B1, &AB, &8C                          ; 3FA9: B1 4A E6... .J.
 EQUS "7lk{{"                                                         ; 3FB1: 37 6C 6B... 7lk
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 3FB6: 84 84 7B... ..{
 EQUB &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84 ; 3FC3: 84 7B 7B... .{{
 EQUB &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B ; 3FD0: 7B 7B 84... {{.
 EQUB &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B ; 3FDD: 7B 84 84... {..
 EQUB &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84, &84, &7B, &7B, &84 ; 3FEA: 84 84 7B... ..{
 EQUB &84, &7B, &7B, &84, &84, &7B, &3B, &84, &84                     ; 3FF7: 84 7B 7B... .{{

 ORG &80FE

 EQUB 0, &81                                                          ; 80FE: 00 81       ..

.Entry4
 BRK                                                                  ; 8100: 00          .

 EQUB 0, 0, 0, 0, 0, 0, 0, &18, &18, &18, &18, &18, 0, &18, 0         ; 8101: 00 00 00... ...
 EQUS "lll"                                                           ; 8110: 6C 6C 6C    lll
 EQUB 0, 0, 0, 0, 0, &36, &36, &7F, &36, &7F, &36, &36, 0, &0C        ; 8113: 00 00 00... ...
 EQUS "?h>"                                                           ; 8121: 3F 68 3E    ?h>
 EQUB &0B, &7E, &18, 0, &60, &66, &0C, &18, &30, &66, 6, 0            ; 8124: 0B 7E 18... .~.
 EQUS "8ll8mf;"                                                       ; 8130: 38 6C 6C... 8ll
 EQUB 0, &0C, &18, &30, 0, 0, 0, 0, 0, &0C, &18                       ; 8137: 00 0C 18... ...
 EQUS "000"                                                           ; 8142: 30 30 30    000
 EQUB &18, &0C, 0, &30, &18, &0C, &0C, &0C, &18, &30, 0, 0, &18       ; 8145: 18 0C 00... ...
 EQUS "~<~"                                                           ; 8152: 7E 3C 7E    ~<~
 EQUB &18,   0,   0, 0, &18, &18, &7E, &18, &18, 0, 0, 0, 0, 0, 0, 0  ; 8155: 18 00 00... ...
 EQUB &18, &18, &30, 0,   0,   0, &7E,   0,   0, 0, 0, 0, 0, 0, 0, 0  ; 8165: 18 18 30... ..0
 EQUB &18, &18,   0, 0,   6, &0C, &18, &30, &60, 0, 0                 ; 8175: 18 18 00... ...
 EQUS "<fn~vf<"                                                       ; 8180: 3C 66 6E... <fn
 EQUB   0, &18, &38, &18, &18, &18, &18, &7E, 0, &3C, &66, 6, &0C     ; 8187: 00 18 38... ..8
 EQUB &18, &30, &7E,   0, &3C, &66,   6, &1C, 6, &66, &3C, 0, &0C     ; 8194: 18 30 7E... .0~
 EQUB &1C                                                             ; 81A1: 1C          .
 EQUS "<l~"                                                           ; 81A2: 3C 6C 7E    <l~
 EQUB &0C, &0C, 0                                                     ; 81A5: 0C 0C 00    ...
 EQUS "~`|"                                                           ; 81A8: 7E 60 7C    ~`|
 EQUB 6, 6, &66, &3C, 0, &1C                                          ; 81AB: 06 06 66... ..f
 EQUS "0`|ff<"                                                        ; 81B1: 30 60 7C... 0`|
 EQUB 0, &7E, 6, &0C, &18                                             ; 81B7: 00 7E 06... .~.
 EQUS "000"                                                           ; 81BC: 30 30 30    000
 EQUB 0                                                               ; 81BF: 00          .
 EQUS "<ff<ff<"                                                       ; 81C0: 3C 66 66... <ff
 EQUB 0                                                               ; 81C7: 00          .
 EQUS "<ff>"                                                          ; 81C8: 3C 66 66... <ff
 EQUB   6, &0C, &38,   0,   0,   0, &18, &18, 0, &18, &18, 0, 0, 0    ; 81CC: 06 0C 38... ..8
 EQUB &18, &18,   0, &18, &18, &30, &0C, &18                          ; 81DA: 18 18 00... ...
 EQUS "0`0"                                                           ; 81E2: 30 60 30    0`0
 EQUB &18, &0C,   0,   0,   0, &7E,   0, &7E,   0,   0,   0, &30, &18 ; 81E5: 18 0C 00... ...
 EQUB &0C,   6, &0C, &18, &30,   0, &3C, &66, &0C, &18, &18,   0, &18 ; 81F2: 0C 06 0C... ...
 EQUB   0                                                             ; 81FF: 00          .
 EQUS "<fnjn`<"                                                       ; 8200: 3C 66 6E... <fn
 EQUB 0                                                               ; 8207: 00          .
 EQUS "<ff~fff"                                                       ; 8208: 3C 66 66... <ff
 EQUB 0                                                               ; 820F: 00          .
 EQUS "|ff|ff|"                                                       ; 8210: 7C 66 66... |ff
 EQUB 0                                                               ; 8217: 00          .
 EQUS "<f```f<"                                                       ; 8218: 3C 66 60... <f`
 EQUB 0                                                               ; 821F: 00          .
 EQUS "xlffflx"                                                       ; 8220: 78 6C 66... xlf
 EQUB 0                                                               ; 8227: 00          .
 EQUS "~``|``~"                                                       ; 8228: 7E 60 60... ~``
 EQUB 0                                                               ; 822F: 00          .
 EQUS "~``|```"                                                       ; 8230: 7E 60 60... ~``
 EQUB 0                                                               ; 8237: 00          .
 EQUS "<f`nff<"                                                       ; 8238: 3C 66 60... <f`
 EQUB 0                                                               ; 823F: 00          .
 EQUS "fff~fff"                                                       ; 8240: 66 66 66... fff
 EQUB   0, &7E, &18, &18, &18, &18, &18, &7E, 0, &3E, &0C, &0C, &0C   ; 8247: 00 7E 18... .~.
 EQUB &0C, &6C, &38,   0                                              ; 8254: 0C 6C 38... .l8
 EQUS "flxpxlf"                                                       ; 8258: 66 6C 78... flx
 EQUB 0                                                               ; 825F: 00          .
 EQUS "``````~"                                                       ; 8260: 60 60 60... ```
 EQUB 0, &63, &77, &7F                                                ; 8267: 00 63 77... .cw
 EQUS "kkcc"                                                          ; 826B: 6B 6B 63... kkc
 EQUB 0                                                               ; 826F: 00          .
 EQUS "ffv~nff"                                                       ; 8270: 66 66 76... ffv
 EQUB 0                                                               ; 8277: 00          .
 EQUS "<fffff<"                                                       ; 8278: 3C 66 66... <ff
 EQUB 0                                                               ; 827F: 00          .
 EQUS "|ff|```"                                                       ; 8280: 7C 66 66... |ff
 EQUB 0                                                               ; 8287: 00          .
 EQUS "<fffjl6"                                                       ; 8288: 3C 66 66... <ff
 EQUB 0                                                               ; 828F: 00          .
 EQUS "|ff|lff"                                                       ; 8290: 7C 66 66... |ff
 EQUB 0                                                               ; 8297: 00          .
 EQUS "<f`<"                                                          ; 8298: 3C 66 60... <f`
 EQUB 6, &66, &3C, 0, &7E, &18, &18, &18, &18, &18, &18, 0            ; 829C: 06 66 3C... .f<
 EQUS "ffffff<"                                                       ; 82A8: 66 66 66... fff
 EQUB 0                                                               ; 82AF: 00          .
 EQUS "fffff<"                                                        ; 82B0: 66 66 66... fff
 EQUB &18, 0                                                          ; 82B6: 18 00       ..
 EQUS "cckk"                                                          ; 82B8: 63 63 6B... cck
 EQUB &7F, &77, &63, 0                                                ; 82BC: 7F 77 63... .wc
 EQUS "ff<"                                                           ; 82C0: 66 66 3C    ff<
 EQUB &18                                                             ; 82C3: 18          .
 EQUS "<ff"                                                           ; 82C4: 3C 66 66    <ff
 EQUB 0                                                               ; 82C7: 00          .
 EQUS "fff<"                                                          ; 82C8: 66 66 66... fff
 EQUB &18, &18, &18, 0, &7E, 6, &0C, &18                              ; 82CC: 18 18 18... ...
 EQUS "0`~"                                                           ; 82D4: 30 60 7E    0`~
 EQUB 0                                                               ; 82D7: 00          .
 EQUS "|`````|"                                                       ; 82D8: 7C 60 60... |``
 EQUB   0, 0, &60, &30, &18, &0C, 6, 0, 0, &3E, 6, 6, 6, 6, 6, &3E, 0 ; 82DF: 00 00 60... ..`
 EQUB &18                                                             ; 82F0: 18          .
 EQUS "<fB"                                                           ; 82F1: 3C 66 42    <fB
 EQUB 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, &FF, &1C                       ; 82F4: 00 00 00... ...
 EQUS "60|00~"                                                        ; 8301: 36 30 7C... 60|
 EQUB 0, 0, 0, &3C, 6                                                 ; 8307: 00 00 00... ...
 EQUS ">f>"                                                           ; 830C: 3E 66 3E    >f>
 EQUB 0                                                               ; 830F: 00          .
 EQUS "``|fff|"                                                       ; 8310: 60 60 7C... ``|
 EQUB 0, 0, 0                                                         ; 8317: 00 00 00    ...
 EQUS "<f`f<"                                                         ; 831A: 3C 66 60... <f`
 EQUB 0, 6, 6                                                         ; 831F: 00 06 06    ...
 EQUS ">fff>"                                                         ; 8322: 3E 66 66... >ff
 EQUB 0, 0, 0                                                         ; 8327: 00 00 00    ...
 EQUS "<f~`<"                                                         ; 832A: 3C 66 7E... <f~
 EQUB 0, &1C                                                          ; 832F: 00 1C       ..
 EQUS "00|000"                                                        ; 8331: 30 30 7C... 00|
 EQUB 0, 0, 0                                                         ; 8337: 00 00 00    ...
 EQUS ">ff>"                                                          ; 833A: 3E 66 66... >ff
 EQUB 6                                                               ; 833E: 06          .
 EQUS "<``|ffff"                                                      ; 833F: 3C 60 60... <``
 EQUB   0, &18, 0, &38, &18, &18, &18, &3C, 0, &18, 0, &38, &18, &18  ; 8347: 00 18 00... ...
 EQUB &18, &18                                                        ; 8355: 18 18       ..
 EQUS "p``flxlf"                                                      ; 8357: 70 60 60... p``
 EQUB 0, &38, &18, &18, &18, &18, &18, &3C, 0, 0, 0, &36, &7F         ; 835F: 00 38 18... .8.
 EQUS "kkc"                                                           ; 836C: 6B 6B 63    kkc
 EQUB 0, 0, 0                                                         ; 836F: 00 00 00    ...
 EQUS "|ffff"                                                         ; 8372: 7C 66 66... |ff
 EQUB 0, 0, 0                                                         ; 8377: 00 00 00    ...
 EQUS "<fff<"                                                         ; 837A: 3C 66 66... <ff
 EQUB 0, 0, 0                                                         ; 837F: 00 00 00    ...
 EQUS "|ff|``"                                                        ; 8382: 7C 66 66... |ff
 EQUB 0, 0                                                            ; 8388: 00 00       ..
 EQUS ">ff>"                                                          ; 838A: 3E 66 66... >ff
 EQUB 6, 7, 0, 0                                                      ; 838E: 06 07 00... ...
 EQUS "lv```"                                                         ; 8392: 6C 76 60... lv`
 EQUB 0, 0, 0                                                         ; 8397: 00 00 00    ...
 EQUS ">`<"                                                           ; 839A: 3E 60 3C    >`<
 EQUB 6, &7C, 0                                                       ; 839D: 06 7C 00    .|.
 EQUS "00|000"                                                        ; 83A0: 30 30 7C... 00|
 EQUB &1C, 0, 0, 0                                                    ; 83A6: 1C 00 00... ...
 EQUS "ffff>"                                                         ; 83AA: 66 66 66... fff
 EQUB 0, 0, 0                                                         ; 83AF: 00 00 00    ...
 EQUS "fff<"                                                          ; 83B2: 66 66 66... fff
 EQUB &18, 0, 0, 0                                                    ; 83B6: 18 00 00... ...
 EQUS "ckk"                                                           ; 83BA: 63 6B 6B    ckk
 EQUB &7F, &36, 0, 0, 0, &66, &3C, &18, &3C, &66, 0, 0, 0             ; 83BD: 7F 36 00... .6.
 EQUS "fff>"                                                          ; 83CA: 66 66 66... fff
 EQUB   6, &3C,   0,   0, &7E, &0C, &18, &30, &7E,   0, &0C, &18, &18 ; 83CE: 06 3C 00... .<.
 EQUB &70, &18, &18, &0C,   0, &18, &18, &18,   0, &18, &18, &18,   0 ; 83DB: 70 18 18... p..
 EQUB &30, &18, &18, &0E, &18, &18, &30,   0, &FB,   0,   0,   0,   0 ; 83E8: 30 18 18... 0..
 EQUB   0,   0,   0, &30, &18, &0C,   6, &0C, &18, &30,   0, &60, &84 ; 83F5: 00 00 00... ...
 EQUB &6F, &B9, &40, &0A, &85, &4C, &A6, &6E, &20, &C4, &85, &20, &F5 ; 8402: 6F B9 40... o.@
 EQUB &85, &20, &87, &92, &A6, &6E, &A5, &8A, &38, &E5, &1F, &8D, &59 ; 840F: 85 20 87... . .
 EQUB &0C, &A5, &8B, &FD, &C0,   9, &18, &69, &0A, &8D, &57, &0C, &A4 ; 841C: 0C A5 8B... ...
 EQUB &6F, &A9,   0, &38, &E5, &8A, &85, &59, &B9, &C0,   9, &E5, &8B ; 8429: 6F A9 00... o..
 EQUB &85, &5A, &20, &7F, &93, &AD, &1F, &14, &D0, &20, &C0, &3F, &F0 ; 8436: 85 5A 20... .Z
 EQUB &1C, &A9, &80, &85, &5A, &A9,   0, &85                          ; 8443: 1C A9 80... ...
 EQUS "YF}f|8f"                                                       ; 844B: 59 46 7D... YF}
 EQUB &84, &66, &81, &A5, &81, &18, &69, &70, &85, &81, &90,   2, &E6 ; 8452: 84 66 81... .f.
 EQUB &84, &A5, &7C, &8D, &5D, &0C, &A5, &7D, &8D, &5E, &0C, &A5, &81 ; 845F: 84 A5 7C... ..|
 EQUB &8D, &5B, &0C, &A5, &84, &8D, &5C, &0C, &60, &A6, &4C, &A9, &40 ; 846C: 8D 5B 0C... .[.
 EQUB &85, &21, &BD, &A1, &9C, &85, &4F, &BC, &A0, &9C, &84, &4E, &A5 ; 8479: 85 21 BD... .!.
 EQUB &59, &85, &74, &A5, &5A, &18, &79, &E0, &9D, &20, &70, &0F, &A4 ; 8486: 59 85 74... Y.t
 EQUB &4E, &B9, &60, &A0, &85, &75, &A5, &8F, &20,   3, &0D, &85, &74 ; 8493: 4E B9 60... N.`
 EQUB &A9,   0                                                        ; 84A0: A9 00       ..
 EQUS "$gP"                                                           ; 84A2: 24 67 50    $gP
 EQUB   3, &20,   9, &10, &85, &75, &AD, &5D, &0C, &18, &65, &74, &85 ; 84A5: 03 20 09... . .
 EQUB &82, &AD, &5E, &0C, &65, &75, &85, &88, &10, &0B, &A9,   0, &38 ; 84B2: 82 AD 5E... ..^
 EQUB &E5, &82, &85, &82, &A9,   0, &E5, &88, &85, &85, &B9, &60, &A0 ; 84BF: E5 82 85... ...
 EQUB &85, &75, &A5, &8E, &20,   3, &0D, &85, &80, &A9,   0, &85, &83 ; 84CC: 85 75 A5... .u.
 EQUB &A5, &67, &85, &86, &20, &87, &92, &A4, &21, &A5, &8A, &18, &6D ; 84D9: A5 67 85... .g.
 EQUB &59, &0C, &99, &A0, &0B, &A5, &8B, &6D, &57, &0C, &99,   0, &A8 ; 84E6: 59 0C 99... Y..
 EQUB &20, &7F, &93, &A4, &4E, &B9, &20, &9F, &0A, &85, &74, &A9,   0 ; 84F3: 20 7F 93...  ..
 EQUB &90,   3, &20,   9, &10, &85, &75, &A5, &74, &18, &6D, &5B, &0C ; 8500: 90 03 20... ..
 EQUB &85, &80, &A5                                                   ; 850D: 85 80 A5    ...
 EQUS "um\"                                                           ; 8510: 75 6D 5C    um\
 EQUB &0C, &A6                                                        ; 8513: 0C A6       ..
 EQUS "n ="                                                           ; 8515: 6E 20 3D    n =
 EQUB &93, &A4, &21, &A5, &8D, &99, &E0, &0A, &A5, &50, &99, &80, &0A ; 8518: 93 A4 21... ..!
 EQUB &E6, &4E, &E6, &21, &A4, &4E, &C4, &4F, &F0,   3, &4C, &85, &84 ; 8525: E6 4E E6... .N.
 EQUB &60, &20,   1, &84, &A5, &7D, &C9, &0F, &6E, &7A, &0C, &20, &75 ; 8532: 60 20 01... ` .
 EQUB &84, &A9, &40, &85, &3B, &A9,   0, &85, &53, &8D, &47, &0C, &A6 ; 853F: 84 A9 40... ..@
 EQUB &4C, &BD, &B6, &9C, &F0, &1D, &4A, &B0,   7, &A5, &5A, &69, &C0 ; 854C: 4C BD B6... L..
 EQUB &4C, &69, &85, &AD, &5C, &0C, &D0,   6, &AD, &5B, &0C, &F0,   9 ; 8559: 4C 69 85... Li.
 EQUB &4A, &49, &80, &10,   4, &A9,   2, &85, &53, &A6, &4C, &BD, &AC ; 8566: 4A 49 80... JI.
 EQUB &9C, &85, &4F, &BC, &AB, &9C, &84, &4E, &B9, &A0, &A1, &A6, &53 ; 8573: 9C 85 4F... ..O
 EQUB &F0,   5, &4D, &47, &0C, &30, &1D, &29, &3C, &85, &19, &B9, &A0 ; 8580: F0 05 4D... ..M
 EQUB &A1, &29,   3, &18, &69,   3, &85, &17, &B9, &E0, &A2, &85, &3C ; 858D: A1 29 03... .).
 EQUB &B9, &20, &A4, &85, &3D, &20, &A9, &2A, &A4, &4E, &C8, &C4, &4F ; 859A: B9 20 A4... . .
 EQUB &90, &D0, &C6, &53, &30,   9, &F0,   7, &A9, &80, &8D, &47, &0C ; 85A7: 90 D0 C6... ...
 EQUB &30, &B9, &A9, &40, &85, &3C, &A9, &0C, &85                     ; 85B4: 30 B9 A9... 0..
 EQUS "=Nz"                                                           ; 85BD: 3D 4E 7A    =Nz
 EQUB &0C, &A4, &6F, &60, &A9,   0, &85, &80, &38, &B9,   0,   9, &FD ; 85C0: 0C A4 6F... ..o
 EQUB   0,   9, &38, &ED, &78, &0C, &85, &86, &10,   5, &38, &A9,   0 ; 85CD: 00 09 38... ..8
 EQUB &E5, &86, &85, &83, &A9,   0, &85, &82, &38, &B9, &80,   9, &FD ; 85DA: E5 86 85... ...
 EQUB &80,   9, &85, &88, &10,   5, &38, &A9,   0, &E5, &88, &85, &85 ; 85E7: 80 09 85... ...
 EQUB &60, &B9,   0, &0A, &38, &FD,   0, &0A, &85, &81, &B9, &40,   9 ; 85F4: 60 B9 00... `..
 EQUB &FD, &40,   9, &85, &84, &60, &A2, &9F, &A9, &55, &9D,   0, &E0 ; 8601: FD 40 09... .@.
 EQUB &9D, &A0, &E0, &CA, &E0, &FF, &D0, &F5, &60, &BC, &84, &AA, &B9 ; 860E: 9D A0 E0... ...
 EQUB &96, &AA, &C9, &FF, &F0,   7, &20, &14, &34, &C8, &4C, &1A, &86 ; 861B: 96 AA C9... ...
 EQUS "` B"                                                           ; 8628: 60 20 42    ` B
 EQUB &86, &20, &E0, &FF, &90, &10, &C9, &1B, &D0, &0C, &98, &48, &A9 ; 862B: 86 20 E0... . .
 EQUB &7E, &20, &F4, &FF, &68, &A8, &4C, &2C, &86, &60, &60, &85, &74 ; 8638: 7E 20 F4... ~ .
 EQUB &29, &7F, &A8, &A9,   3, &85, &75, &A6, &74, &10,   3, &BE, &9D ; 8645: 29 7F A8... )..
 EQUB &86, &A5, &75, &D0,   6, &8E, &21, &D0, &4C, &96, &86, &C9,   2 ; 8652: 86 A5 75... ..u
 EQUB &D0,   9, &8E, &9C, &86, &8E, &23, &D0, &4C, &96, &86, &90, &0E ; 865F: D0 09 8E... ...
 EQUB &8A, &2C, &10, &9B, &10,   2,   9,   8, &20, &FE, &9A, &4C, &96 ; 866C: 8A 2C 10... .,.
 EQUB &86, &8A, &8D, &22, &D0, &0A, &0A, &0A, &0A, &0D, &9C, &86, &A2 ; 8679: 86 8A 8D... ...
 EQUB   0, &9D,   0, &CC, &9D,   0, &CD, &9D,   0, &CE, &9D,   0, &CF ; 8686: 00 9D 00... ...
 EQUB &CA, &D0, &F1, &88, &C6, &75, &10, &B1, &60,   0,   6,   0,   3 ; 8693: CA D0 F1... ...
 EQUB   7,   6,   0,   2,   7, &AD, &1B, &21, &8D, &D3, &0C, &38, &E9 ; 86A0: 07 06 00... ...
 EQUB   1, &F0,   9, &A0, &FF, &0A, &C8, &90, &FC, &B9, &C4, &15, &8D ; 86AD: 01 F0 09... ...
 EQUB &CF, &0C, &A9, &60, &8D, &D2, &0C, &AD, &B0, &87, &85, &A5, &A5 ; 86BA: CF 0C A9... ...
 EQUB &A3, &85, &A6, &A5, &A4, &85, &A7,   6, &A5, &26, &A6, &26, &A7 ; 86C7: A3 85 A6... ...
 EQUB   6, &A5, &26, &A6, &26, &A7, &AD, &B0, &87, &18, &65, &A5, &8D ; 86D4: 06 A5 26... ..&
 EQUB &B0, &87, &A5, &A3, &65, &A6, &85, &A3, &A5, &A4, &65, &A7, &85 ; 86E1: B0 87 A5... ...
 EQUB &A4, &AA, &A4, &A3, &8C, &D0, &0C, &18, &65, &9D, &2D, &CF, &0C ; 86EE: A4 AA A4... ...
 EQUB &CD, &D3, &0C, &90,   3, &ED, &D3, &0C, &85, &9D, &8A, &4E, &D0 ; 86FB: CD D3 0C... ...
 EQUB &0C                                                             ; 8708: 0C          .
 EQUS "**)"                                                           ; 8709: 2A 2A 29    **)
 EQUB   3, &85, &9F, &AD, &D0, &0C, &29, &1F, &85, &13, &4A, &18, &65 ; 870C: 03 85 9F... ...
 EQUB &13, &4A, &85, &9E, &AA, &A5, &9D, &0A, &0A, &0A,   5, &9F,   8 ; 8719: 13 4A 85... .J.
 EQUB &18, &7D, &9C, &3D, &85, &62, &A9,   0                          ; 8726: 18 7D 9C... .}.
 EQUS "*(}"                                                           ; 872E: 2A 28 7D    *(}
 EQUB &CE, &3D, &85, &63, &A5, &9D, &18, &65, &96, &C9, &28, &90,   2 ; 8731: CE 3D 85... .=.
 EQUB &E9, &28, &0A, &0A, &0A,   5, &9F, &85, &92, &A9,   0, &2A, &85 ; 873E: E9 28 0A... .(.
 EQUB &93, &A5, &9E, &18, &65, &97, &C9, &19, &90,   2, &E9, &19, &AA ; 874B: 93 A5 9E... ...
 EQUB &BD,   0, &3A, &18, &65, &92, &85, &64, &85, &99, &BD           ; 8758: BD 00 3A... ..:
 EQUS " :e"                                                           ; 8763: 20 3A 65     :e
 EQUB &93, &85, &65, &18                                              ; 8766: 93 85 65... ..e
 EQUS "}@:"                                                           ; 876A: 7D 40 3A    }@:
 EQUB &85, &9A, &AD, &D0, &0C                                         ; 876D: 85 9A AD... ...
 EQUS "JJJJJ"                                                         ; 8772: 4A 4A 4A... JJJ
 EQUB &AA, &A0,   4, &B1, &62, &3D, &8E, &22, &85, &13, &B1, &64, &3D ; 8777: AA A0 04... ...
 EQUB   0, &95,   5, &13, &91, &64, &91, &99, &8A, &49,   3, &AA, &98 ; 8784: 00 95 05... ...
 EQUB &38, &E9,   4, &A8, &F0, &E3, &2C, &1E, &0C, &30, &13, &CE, &D2 ; 8791: 38 E9 04... 8..
 EQUB &0C, &D0, &0B                                                   ; 879E: 0C D0 0B    ...
 EQUS " ,5"                                                           ; 87A1: 20 2C 35     ,5
 EQUB &CE, &99, &20, &F0,   6, &4C, &BC, &86, &4C, &C1, &86, &60,   1 ; 87A4: CE 99 20... ..
 EQUB &48, &20, &1C, &35, &A9,   0, &8D, &15, &D0, &A2, &27, &A9, &F0 ; 87B1: 48 20 1C... H .
 EQUB &9D,   0, &7C, &CA, &10, &FA, &A9,   6, &8D, &73, &0C, &A9, &E6 ; 87BE: 9D 00 7C... ..|
 EQUB &8D, &74, &0C, &68, &20,   1, &88, &A0,   0, &8C, &C9, &0C, &8C ; 87CB: 8D 74 0C... .t.
 EQUB &5F, &0C, &AD, &1C, &0C, &20, &19, &88, &A9,   3, &8D, &4C, &0C ; 87D8: 5F 0C AD... _..
 EQUB &A9,   1, &85, &91, &A9, &C0, &8D, &4D, &0C, &8D, &6D, &0C, &4E ; 87E5: A9 01 85... ...
 EQUB &1E, &0C, &A9, &32, &20, &8F, &88, &20, &9F, &1F, &A9, &1E, &4C ; 87F2: 1E 0C A9... ...
 EQUB   1, &88, &85, &1E, &A9, &1E, &85, &15, &20, &5F, &94           ; 87FF: 01 88 85... ...
 EQUS " ,5"                                                           ; 880A: 20 2C 35     ,5
 EQUB &C6, &15, &D0, &F6, &C6, &1E, &D0, &EE                          ; 880D: C6 15 D0... ...
 EQUS "`L0?"                                                          ; 8815: 60 4C 30... `L0
 EQUB &8D, &41, &0A, &B9, &55, &88, &18, &6D, &82,   9, &8D, &81,   9 ; 8819: 8D 41 0A... .A.
 EQUB &AD, &42,   9, &18, &79, &75, &88, &8D, &41,   9, &AD,   2,   9 ; 8826: AD 42 09... .B.
 EQUB &8D,   1,   9, &B9, &72, &88, &8D, &42,   1, &B9, &7B, &88, &8D ; 8833: 8D 01 09... ...
 EQUB &C2,   9, &A9,   0, &8D,   2, &0A, &8D,   1, &0A, &B9, &78, &88 ; 8840: C2 09 A9... ...
 EQUB &8D, &C1,   9, &A2,   2, &86, &6E, &60,   5,   7,   7, &20, &20 ; 884D: 8D C1 09... ...
 EQUB &14, &A2,   3, &A0,   0, &A9, &80, &20, &AB, &13, &A2,   4, &20 ; 885A: 14 A2 03... ...
 EQUB &17, &86, &20, &E1                                              ; 8867: 17 86 20... ..
 EQUS "3 P"                                                           ; 886B: 33 20 50    3 P
 EQUB &14, &4C, &74, &10, &F4, &FB, &FB,   0,   1,   0, &80, &8E, &CE ; 886E: 14 4C 74... .Lt
 EQUB   0, &F8, &F8, &A0,   1, &20, &87, &88, &A0,   2, &A9,   6, &20 ; 887B: 00 F8 F8... ...
 EQUB &19, &88, &A0,   1, &4C, &33, &85, &8D, &E7, &0C, &A9,   3, &8D ; 8888: 19 88 A0... ...
 EQUB &73, &0C, &A9,   1, &8D, &18, &AC, &60, &FF,   0,   0, &FF, &FF ; 8895: 73 0C A9... s..
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; 88A2: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 88AF: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 88BC: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; 88C9: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; 88D6: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 88E3: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 88F0: FF FF 00... ...
 EQUB &BF,   0,   0, &78, &A9, &2F, &85,   0, &A9, &35, &85,   1, &A9 ; 88FD: BF 00 00... ...
 EQUB &98, &8D, &FA, &FF, &A9, &8F, &8D, &FB, &FF, &A9, &9E, &8D, &FE ; 890A: 98 8D FA... ...
 EQUB &FF, &A9, &8F, &8D, &FF, &FF, &A9, &D1, &8D, &C3, &FF, &A9, &8E ; 8917: FF A9 8F... ...
 EQUB &8D, &C4, &FF, &A9, &0C, &8D, &C6, &FF, &A9, &8F, &8D, &C7, &FF ; 8924: 8D C4 FF... ...
 EQUB &A9, &6B, &8D, &EF, &FF, &A9, &8A, &8D, &F0, &FF, &A9, &2C, &8D ; 8931: A9 6B 8D... .k.
 EQUB &E1, &FF, &A9, &8D, &8D, &E2, &FF, &A9, &81, &8D, &F2, &FF, &A9 ; 893E: E1 FF A9... ...
 EQUB &8D, &8D, &F3, &FF, &A9, &78, &8D, &F5, &FF, &A9, &8F, &8D, &F6 ; 894B: 8D 8D F3... ...
 EQUB &FF, &A9, &4C, &8D, &C2, &FF, &8D, &C5, &FF, &8D, &EE, &FF, &8D ; 8958: FF A9 4C... ..L
 EQUB &E0, &FF, &8D, &F1, &FF, &8D, &F4, &FF, &A9,   1, &8D, &1A, &D0 ; 8965: E0 FF 8D... ...
 EQUB &A9, &FF, &8D, &19, &D0, &A9, &7F, &8D, &0D, &DC, &8D, &0D, &DD ; 8972: A9 FF 8D... ...
 EQUB &A9, &64, &8D, &19, &D0, &A9, &1B, &8D, &11, &D0, &A9, &D8, &8D ; 897F: A9 64 8D... .d.
 EQUB &16, &D0, &A9,   0, &8D, &15, &D0, &8D, &1D, &D0, &8D, &17, &D0 ; 898C: 16 D0 A9... ...
 EQUB &8D, &25, &D0, &58, &20, &C5, &89, &20, &22, &8A, &20, &36, &8A ; 8999: 8D 25 D0... .%.
 EQUB &20,   3, &8A, &A9,   8, &8D,   4, &D4, &8D, &0B, &D4, &8D, &12 ; 89A6: 20 03 8A...  ..
 EQUB &D4, &A9, &0F, &8D, &18, &D4, &A9,   0, &8D, &15, &D4, &8D, &16 ; 89B3: D4 A9 0F... ...
 EQUB &D4, &8D, &17, &D4, &60, &A2,   7, &BD, &E3, &89, &9D, &E8, &82 ; 89C0: D4 8D 17... ...
 EQUB &BD, &EB, &89, &9D, &F8, &82, &BD, &F3, &89, &9D, &D8, &83, &BD ; 89CD: BD EB 89... ...
 EQUB &FB, &89, &9D, &E0, &83, &CA, &10, &E5, &60,   0,   8,   4, &3E ; 89DA: FB 89 9D... ...
 EQUB   4,   8,   0,   0,   0,   0,   0, &7C,   0,   0,   0,   0, &F0 ; 89E7: 04 08 00... ...
 EQUB &F0, &0F, &0F, &0F, &F0, &F0,   0, &F0, &F0,   0,   0,   0, &F0 ; 89F4: F0 0F 0F... ...
 EQUB &F0,   0, &A9,   0, &8D, &20, &D0, &78, &AD,   2, &DD,   9,   3 ; 8A01: F0 00 A9... ...
 EQUB &8D,   2, &DD, &AD,   0, &DD, &29, &FC,   9,   2, &8D,   0, &DD ; 8A0E: 8D 02 DD... ...
 EQUB &A9, &78, &8D, &18, &D0, &58, &60, &A2,   0, &A9, &0D, &9D,   0 ; 8A1B: A9 78 8D... .x.
 EQUB &D8, &9D,   0, &D9, &9D,   0, &DA, &9D,   0, &DB, &CA, &D0, &F1 ; 8A28: D8 9D 00... ...
 EQUB &60, &A9,   6, &8D, &21, &D0, &A9,   0, &8D, &22, &D0, &A9,   1 ; 8A35: 60 A9 06... `..
 EQUB &8D, &23, &D0, &A2,   0, &8A, &9D,   0, &5C, &9D,   0, &5D, &9D ; 8A42: 8D 23 D0... .#.
 EQUB   0, &5E, &9D,   0, &5F, &9D,   0, &58, &9D,   0, &59, &9D,   0 ; 8A4F: 00 5E 9D... .^.
 EQUB &5A, &9D,   0, &5B, &CA, &D0, &E4, &60, &60,   0, &55, &AA, &FF ; 8A5C: 5A 9D 00... Z..
 EQUB   0,   0, &8D, &EB, &8C, &8E, &EC, &8C, &8C, &ED, &8C, &AD, &69 ; 8A69: 00 00 8D... ...
 EQUB &8A, &D0,   6, &AD, &EB, &8C, &4C, &13, &8B, &EE, &6A, &8A, &C9 ; 8A76: 8A D0 06... ...
 EQUB &19, &D0, &13, &AD, &6A, &8A, &C9,   5, &D0,   9, &AD, &EB, &8C ; 8A83: 19 D0 13... ...
 EQUB &8D, &B5, &8C, &4C, &0B, &8B, &4C, &85, &8C, &C9, &1F, &D0, &1A ; 8A90: 8D B5 8C... ...
 EQUB &AD, &6A, &8A, &C9,   2, &F0, &0A, &AD, &EB, &8C, &0A, &8D, &E5 ; 8A9D: AD 6A 8A... .j.
 EQUB &8C, &4C, &10, &8B, &AD, &EB, &8C, &8D, &E6, &8C, &4C, &0B, &8B ; 8AAA: 8C 4C 10... .L.
 EQUB &C9, &12, &D0, &36, &AD, &6A, &8A, &C9,   1, &F0, &4E, &AE, &EB ; 8AB7: C9 12 D0... ...
 EQUB &8C, &10, &17, &8A, &29, &7F, &AA, &BD, &65, &8A, &8D, &B4, &8C ; 8AC4: 8C 10 17... ...
 EQUB &AE, &AF, &8C, &E0,   5, &D0, &16, &8D, &E4, &8C, &4C, &0B, &8B ; 8AD1: AE AF 8C... ...
 EQUB &BD, &65, &8A, &8D, &B3, &8C, &AE, &AF, &8C, &E0,   5, &D0,   3 ; 8ADE: BD 65 8A... .e.
 EQUB &8D, &E3, &8C, &4C, &0B, &8B, &C9, &11, &D0, &16, &AD, &EB, &8C ; 8AEB: 8D E3 8C... ...
 EQUB &29, &7F, &AA, &BD, &65, &8A, &8D, &B2, &8C, &AE, &AF, &8C, &E0 ; 8AF8: 29 7F AA... )..
 EQUB   4, &D0,   3, &8D, &E4, &8C, &A9,   0, &8D, &69, &8A, &4C, &85 ; 8B05: 04 D0 03... ...
 EQUB &8C, &C9, &1F, &F0, &0C, &C9, &12, &F0,   8, &C9, &19, &F0,   4 ; 8B12: 8C C9 1F... ...
 EQUB &C9, &11, &D0, &0B, &8D, &69, &8A, &A9,   0, &8D, &6A, &8A, &4C ; 8B1F: C9 11 D0... ...
 EQUB &85, &8C, &C9,   9, &D0, &12, &AD, &E5, &8C, &18, &69,   2, &C9 ; 8B2C: 85 8C C9... ...
 EQUB &28, &90,   2, &A9,   0, &8D, &E5, &8C, &4C, &85, &8C, &C9,   8 ; 8B39: 28 90 02... (..
 EQUB &D0, &1A, &CE, &E5, &8C, &CE, &E5, &8C, &10, &0F, &CE, &E6, &8C ; 8B46: D0 1A CE... ...
 EQUB &10,   5, &A9, &18, &8D, &E6, &8C, &A9, &26, &8D, &E5, &8C, &4C ; 8B53: 10 05 A9... ...
 EQUB &85, &8C, &C9, &0A, &D0,   6, &20, &8F, &8C, &4C, &85, &8C, &C9 ; 8B60: 85 8C C9... ...
 EQUB &0D, &D0,   8, &A9,   0, &8D, &E5, &8C, &4C, &85, &8C, &C9, &20 ; 8B6D: 0D D0 08... ...
 EQUB &B0, &36, &C9,   4, &D0, &17, &8D, &AF, &8C, &A9,   0, &8D, &B0 ; 8B7A: B0 36 C9... .6.
 EQUB &8C, &AD, &B2, &8C, &8D, &E4, &8C, &AD, &B1, &8C, &8D, &E3, &8C ; 8B87: 8C AD B2... ...
 EQUB &4C, &85, &8C, &C9,   5, &D0, &14, &8D, &AF, &8C, &A9, &FF, &8D ; 8B94: 4C 85 8C... L..
 EQUB &B0, &8C, &AD, &B4, &8C, &8D, &E4, &8C, &AD, &B3, &8C, &8D, &E3 ; 8BA1: B0 8C AD... ...
 EQUB &8C, &4C, &85, &8C, &C9, &7F, &D0, &1F, &A9,   8, &20, &6B, &8A ; 8BAE: 8C 4C 85... .L.
 EQUB &AD, &B0, &8C, &48, &A9,   0, &8D, &B0, &8C, &A9                ; 8BBB: AD B0 8C... ...
 EQUS "  k"                                                           ; 8BC5: 20 20 6B      k
 EQUB &8A, &68, &8D, &B0, &8C, &A9,   8, &20, &6B, &8A, &4C, &85, &8C ; 8BC8: 8A 68 8D... .h.
 EQUB &C9, &80, &90,   3, &4C, &85, &8C, &85, &F0, &A9,   0,   6, &F0 ; 8BD5: C9 80 90... ...
 EQUB &2A,   6, &F0, &2A,   6, &F0, &2A, &18, &69, &80, &85, &F1, &AD ; 8BE2: 2A 06 F0... *..
 EQUB &E6, &8C, &0A, &0A, &18, &6D, &E6, &8C, &8D, &E7, &8C, &A9,   0 ; 8BEF: E6 8C 0A... ...
 EQUB &0E, &E7, &8C, &2A, &0E, &E7, &8C, &2A, &0E, &E7, &8C, &2A, &8D ; 8BFC: 0E E7 8C... ...
 EQUB &E8, &8C, &AD, &E7, &8C, &18, &6D, &E5, &8C, &8D, &E1, &8C, &85 ; 8C09: E8 8C AD... ...
 EQUB &F2, &AD, &E8, &8C, &69,   0, &8D, &E2, &8C, &69, &CC, &85, &F3 ; 8C16: F2 AD E8... ...
 EQUB &AD, &E2, &8C, &0E, &E1, &8C, &2A, &0E, &E1, &8C, &2A, &0E, &E1 ; 8C23: AD E2 8C... ...
 EQUB &8C, &2A, &18, &69, &E0, &85, &F5, &AD, &E1, &8C, &85, &F4, &A0 ; 8C30: 8C 2A 18... .*.
 EQUB   7, &2C, &B5, &8C, &10,   3, &E6, &F4, &88, &B1, &F0           ; 8C3D: 07 2C B5... .,.
 EQUS "JJJJ"                                                          ; 8C48: 4A 4A 4A... JJJ
 EQUB &AA, &20, &B6, &8C, &88, &10, &F3, &A5, &F4, &18, &69,   8, &85 ; 8C4C: AA 20 B6... . .
 EQUB &F4, &A5, &F5, &69,   0, &85, &F5, &A0,   7, &2C, &B5, &8C, &10 ; 8C59: F4 A5 F5... ...
 EQUB   1, &88, &B1, &F0, &29, &0F, &AA, &20, &B6, &8C, &88, &10, &F5 ; 8C66: 01 88 B1... ...
 EQUB &AD, &E5, &8C, &18, &69,   2, &C9, &28, &90,   5, &20, &8F, &8C ; 8C73: AD E5 8C... ...
 EQUB &A9,   0, &8D, &E5, &8C, &AD, &EB, &8C, &AE, &EC, &8C, &AC, &ED ; 8C80: A9 00 8D... ...
 EQUB &8C, &60, &AD, &E6, &8C, &18, &69,   1, &C9, &19, &90,   2, &A9 ; 8C8D: 8C 60 AD... .`.
 EQUB   0, &8D, &E6, &8C, &60,   0,   3, &0C, &0F                     ; 8C9A: 00 8D E6... ...
 EQUS "03<?"                                                          ; 8CA3: 30 33 3C... 03<
 EQUB &C0, &C3, &CC, &CF, &F0, &F3, &FC, &FF,   4,   0, &FF,   0, &FF ; 8CA7: C0 C3 CC... ...
 EQUB   0,   0, &BD, &9F, &8C, &8D, &EE, &8C, &49, &FF, &8D, &E8, &8C ; 8CB4: 00 00 BD... ...
 EQUB &31, &F4, &2D, &B0, &8C, &8D, &E7, &8C, &AD, &E8, &8C, &2D, &E4 ; 8CC1: 31 F4 2D... 1.-
 EQUB &8C, &0D, &E7, &8C, &8D, &E7, &8C, &AD, &EE, &8C, &2D, &E3, &8C ; 8CCE: 8C 0D E7... ...
 EQUB &0D, &E7, &8C, &91, &F4, &60,   0,   0, &FF,   0,   0,   0,   0 ; 8CDB: 0D E7 8C... ...
 EQUB   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   2,   5,   7 ; 8CE8: 00 00 00... ...
 EQUB   6,   4,   3,   1, &78, &A9, &FF, &8D,   2, &DC, &A9,   0, &8D ; 8CF5: 06 04 03... ...
 EQUB   3, &DC, &8A, &29,   7, &A8, &B9, &24, &8D, &49, &FF, &8D,   0 ; 8D02: 03 DC 8A... ...
 EQUB &DC, &8A                                                        ; 8D0F: DC 8A       ..
 EQUS "JJJ"                                                           ; 8D11: 4A 4A 4A    JJJ
 EQUB &A8, &A2,   0, &AD,   1, &DC, &49, &FF, &39, &24, &8D, &F0,   1 ; 8D14: A8 A2 00... ...
 EQUB &CA, &58, &60,   1,   2,   4,   8, &10, &20, &40, &80, &8E, &EC ; 8D21: CA 58 60... .X`
 EQUB &8C, &8C, &ED, &8C, &AE, &F0, &8C, &20, &F9, &8C, &30, &F8, &A9 ; 8D2E: 8C 8C ED... ...
 EQUB   0, &8D, &EF, &8C, &A2, &39, &20, &F9, &8C, &30, &0C, &A2, &26 ; 8D3B: 00 8D EF... ...
 EQUB &20, &F9, &8C, &30,   5, &A9, &40, &8D, &EF, &8C, &A2, &3F, &8E ; 8D48: 20 F9 8C...  ..
 EQUB &E7, &8C, &E0, &39, &F0,   9, &E0, &26, &F0,   5, &20, &F9, &8C ; 8D55: E7 8C E0... ...
 EQUB &30,   8, &AE, &E7, &8C, &CA, &10, &EA, &30, &CE, &AD, &E7, &8C ; 8D62: 30 08 AE... 0..
 EQUB &8D, &F0, &8C, &0D, &EF, &8C, &AA, &BD, &B3, &8F, &AE, &EC, &8C ; 8D6F: 8D F0 8C... ...
 EQUB &AC, &ED, &8C, &18, &60, &C9, &0A, &F0,   5, &C9,   7, &F0, &2B ; 8D7C: AC ED 8C... ...
 EQUB &60, &84, &F3, &86, &F2, &A0,   0, &B1, &F2, &85, &F0, &A9,   0 ; 8D89: 60 84 F3... `..
 EQUB   6, &F0, &2A,   6, &F0, &2A,   6, &F0, &2A, &18, &69, &80, &85 ; 8D96: 06 F0 2A... ..*
 EQUB &F1, &E6, &F2, &D0,   2, &E6, &F3, &A0,   7, &B1, &F0, &91, &F2 ; 8DA3: F1 E6 F2... ...
 EQUB &88, &10, &F9, &60, &86, &F6, &84, &F7, &A0,   0, &B1, &F6, &AA ; 8DB0: 88 10 F9... ...
 EQUB &8D, &83, &8E, &A9, &80, &9D, &96, &8E, &9D, &86, &8E, &BD, &BB ; 8DBD: 8D 83 8E... ...
 EQUB &8E, &AA, &A0,   1, &B1, &F6, &29, &FE, &9D,   4, &D4, &A0,   2 ; 8DCA: 8E AA A0... ...
 EQUB &B1, &F6, &9D,   5, &D4, &A0,   3, &B1, &F6, &9D,   6, &D4, &A9 ; 8DD7: B1 F6 9D... ...
 EQUB   0, &9D,   2, &D4, &A0,   5, &B1, &F6, &8D, &82, &8E, &29, &0F ; 8DE4: 00 9D 02... ...
 EQUB &9D,   3, &D4, &A0,   4, &B1, &F6, &A8, &B9, &33, &90, &8D, &80 ; 8DF1: 9D 03 D4... ...
 EQUB &8E, &B9, &33, &91, &2C, &82, &8E, &10, &13, &48, &AD, &82, &8E ; 8DFE: 8E B9 33... ..3
 EQUS "JJJJ)"                                                         ; 8E0B: 4A 4A 4A... JJJ
 EQUB 7, &A8                                                          ; 8E10: 07 A8       ..
 EQUS "hJn"                                                           ; 8E12: 68 4A 6E    hJn
 EQUB &80, &8E, &88, &10, &F9, &9D,   1, &D4, &AD, &80, &8E, &9D,   0 ; 8E15: 80 8E 88... ...
 EQUB &D4, &A0,   1, &B1, &F6, &9D,   4, &D4, &AE, &83, &8E, &A0,   1 ; 8E22: D4 A0 01... ...
 EQUB &B1, &F6, &29, &FE, &9D, &A2, &8E, &A0,   4, &B1, &F6, &9D, &8A ; 8E2F: B1 F6 29... ..)
 EQUB &8E, &A0,   3, &B1, &F6, &29, &0F, &A8, &B9, &C1, &8E, &9D, &8E ; 8E3C: 8E A0 03... ...
 EQUB &8E, &A0,   7, &B1, &F6, &A8, &30, &27, &A9,   0, &9D, &9A, &8E ; 8E49: 8E A0 07... ...
 EQUB &9D, &9E, &8E, &A9,   7, &8D, &84, &8E, &BD, &BE, &8E, &AA, &B9 ; 8E56: 9D 9E 8E... ...
 EQUB &40, &AC, &9D, &A6, &8E, &E8, &C8, &CE, &84, &8E, &D0, &F3, &AE ; 8E63: 40 AC 9D... @..
 EQUB &83, &8E, &BD, &BE, &8E, &9D, &96, &8E, &A0,   6, &B1, &F6, &9D ; 8E70: 83 8E BD... ...
 EQUB &86, &8E, &60,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0 ; 8E7D: 86 8E 60... ..`
 EQUB   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0, &FF ; 8E8A: 00 00 00... ...
 EQUB &FF, &FF, &FF,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0 ; 8E97: FF FF FF... ...
 EQUB   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0 ; 8EA4: 00 00 00... ...
 EQUB   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   7, &0E ; 8EB1: 00 00 00... ...
 EQUB   0,   7, &0E,   1,   2,   3,   3,   6,   9, &0B, &0C, &0F      ; 8EBE: 00 07 0E... ...
 EQUS "&Kx"                                                           ; 8ECA: 26 4B 78    &Kx
 EQUB &96, &FF, &FF, &FF, &A2,   2, &BD, &86, &8E, &F0, &16, &30, &2E ; 8ECD: 96 FF FF... ...
 EQUB &DE, &86, &8E, &D0, &29, &BC, &BB, &8E, &BD, &A2, &8E, &99,   4 ; 8EDA: DE 86 8E... ...
 EQUB &D4, &BD, &8E, &8E, &9D, &92, &8E, &BD, &92, &8E, &F0, &15, &DE ; 8EE7: D4 BD 8E... ...
 EQUB &92, &8E, &D0, &10, &A9, &80, &9D, &96, &8E, &BC, &BB, &8E, &A9 ; 8EF4: 92 8E D0... ...
 EQUB   0, &99,   6, &D4, &99,   4, &D4, &CA, &10, &C8, &60, &A2,   2 ; 8F01: 00 99 06... ...
 EQUB &8D, &85, &8E, &BC, &96, &8E, &30, &57, &B9, &A6, &8E, &2D, &85 ; 8F0E: 8D 85 8E... ...
 EQUB &8E, &F0, &4F, &DE, &9A, &8E, &30, &14, &D0, &24, &BD, &9E, &8E ; 8F1B: 8E F0 4F... ..O
 EQUB &18, &69,   1, &C9,   3, &90, &0A, &BC, &96, &8E, &B9, &A6, &8E ; 8F28: 18 69 01... .i.
 EQUB &30, &3A, &A9,   0, &9D, &9E, &8E, &18, &7D, &96, &8E, &A8, &B9 ; 8F35: 30 3A A9... 0:.
 EQUB &AA, &8E, &9D, &9A, &8E, &F0, &DC, &BD, &9E, &8E, &18, &7D, &96 ; 8F42: AA 8E 9D... ...
 EQUB &8E, &A8, &B9, &A7, &8E, &18, &7D, &8A, &8E, &9D, &8A, &8E, &A8 ; 8F4F: 8E A8 B9... ...
 EQUB &B9, &33, &90, &48, &B9, &33, &91, &BC, &BB, &8E, &99,   1, &D4 ; 8F5C: B9 33 90... .3.
 EQUB &68, &99,   0, &D4, &CA, &10, &A1, &60, &A9, &80, &9D, &96, &8E ; 8F69: 68 99 00... h..
 EQUB &D0, &F5, &C9, &81, &F0, &19, &C9, &15, &F0,   1, &60, &BC, &BB ; 8F76: D0 F5 C9... ...
 EQUB &8E, &A9, &80, &9D, &96, &8E, &9D, &86, &8E, &A9,   0, &99,   6 ; 8F83: 8E A9 80... ...
 EQUB &D4, &99,   4, &D4, &60, &4C, &F9, &8C, &48, &AD, &0D, &DD      ; 8F90: D4 99 04... ...
 EQUS "h@xH"                                                          ; 8F9C: 68 40 78... h@x
 EQUB &D8, &AD, &0D, &DC, &AD, &0D, &DD, &AD, &19, &D0, &10, 5, &A9   ; 8FA0: D8 AD 0D... ...
 EQUB &FF, &8D, &19, &D0, &68, &40, &7F                               ; 8FAD: FF 8D 19... ...
 EQUS "3579+\1"                                                       ; 8FB4: 33 35 37... 357
 EQUB &0D                                                             ; 8FBB: 0D          .
 EQUS "WRYIP*"                                                        ; 8FBC: 57 52 59... WRY
 EQUB 0, 0                                                            ; 8FC2: 00 00       ..
 EQUS "ADGJL;"                                                        ; 8FC4: 41 44 47... ADG
 EQUB 0, 0                                                            ; 8FCA: 00 00       ..
 EQUS "4680-"                                                         ; 8FCC: 34 36 38... 468
 EQUB &1E, &32, 0                                                     ; 8FD1: 1E 32 00    .2.
 EQUS "ZCBM."                                                         ; 8FD4: 5A 43 42... ZCB
 EQUB &10, &20, 0                                                     ; 8FD9: 10 20 00    . .
 EQUS "SFHK:="                                                        ; 8FDC: 53 46 48... SFH
 EQUB 0, 0                                                            ; 8FE2: 00 00       ..
 EQUS "ETUO@^Q"                                                       ; 8FE4: 45 54 55... ETU
 EQUB 0, &10                                                          ; 8FEB: 00 10       ..
 EQUS "XVN,/"                                                         ; 8FED: 58 56 4E... XVN
 EQUB 0, &7F                                                          ; 8FF2: 00 7F       ..
 EQUS "3579+\1"                                                       ; 8FF4: 33 35 37... 357
 EQUB &0D                                                             ; 8FFB: 0D          .
 EQUS "wryip*"                                                        ; 8FFC: 77 72 79... wry
 EQUB 0, 0                                                            ; 9002: 00 00       ..
 EQUS "adgjl;"                                                        ; 9004: 61 64 67... adg
 EQUB 0, 0                                                            ; 900A: 00 00       ..
 EQUS "4680-"                                                         ; 900C: 34 36 38... 468
 EQUB &1E, &32, 0                                                     ; 9011: 1E 32 00    .2.
 EQUS "zcbm."                                                         ; 9014: 7A 63 62... zcb
 EQUB 0, &20, 0                                                       ; 9019: 00 20 00    . .
 EQUS "sfhk:="                                                        ; 901C: 73 66 68... sfh
 EQUB 0, 0                                                            ; 9022: 00 00       ..
 EQUS "etuo@^q"                                                       ; 9024: 65 74 75... etu
 EQUB 0, 0                                                            ; 902B: 00 00       ..
 EQUS "xvn,?"                                                         ; 902D: 78 76 6E... xvn
 EQUB 0                                                               ; 9032: 00          .
 EQUS "4Sr"                                                           ; 9033: 34 53 72    4Sr
 EQUB &91, &B1, &D1, &F2, &13                                         ; 9036: 91 B1 D1... ...
 EQUS "5Wz"                                                           ; 903B: 35 57 7A    5Wz
 EQUB &9E, &C1, &E6, &0B                                              ; 903E: 9E C1 E6... ...
 EQUS "0V|"                                                           ; 9042: 30 56 7C    0V|
 EQUB &A3, &CB, &F3, &1C, &45, &6F, &9A, &C5, &F1, &1D, &4A, &78, &A7 ; 9045: A3 CB F3... ...
 EQUB &D6,   6, &36, &67, &99, &CC, &FF, &33, &68, &9E, &D4, &0B, &43 ; 9052: D6 06 36... ..6
 EQUB &7C, &B6, &F0, &2C, &68, &A5, &E3, &22, &62, &A2, &E4, &27, &6A ; 905F: 7C B6 F0... |..
 EQUB &AF, &F4, &3B, &83, &CB, &15, &60, &AC, &F9, &47, &96, &E6, &38 ; 906C: AF F4 3B... ..;
 EQUB &8B, &DF, &34, &8A, &E2, &3B, &95, &F0, &4D, &AB, &0B, &6C, &CE ; 9079: 8B DF 34... ..4
 EQUB &32, &98, &FE, &67, &D0, &3C, &A8, &17, &87, &F9, &6C, &E1, &58 ; 9086: 32 98 FE... 2..
 EQUB &D0, &4A, &C6, &44, &C3, &45, &C8, &4E, &D5, &5E, &E9, &76,   5 ; 9093: D0 4A C6... .J.
 EQUB &97, &2A, &C0, &57, &F1, &8D, &2C, &CD, &70, &15, &BD, &67, &14 ; 90A0: 97 2A C0... .*.
 EQUB &C3, &75, &2A, &E1, &9B, &57, &16, &D8, &9D, &65, &2F, &FD, &CD ; 90AD: C3 75 2A... .u*
 EQUB &A1                                                             ; 90BA: A1          .
 EQUS "wQ."                                                           ; 90BB: 77 51 2E    wQ.
 EQUB &0E, &F1, &D8, &C2, &AF, &A0, &94, &8C, &88, &87, &8A, &91, &9B ; 90BE: 0E F1 D8... ...
 EQUB &A9, &BC, &D2, &EC, &0B, &2D, &54, &7F, &AF, &E3, &1B, &58, &99 ; 90CB: A9 BC D2... ...
 EQUB &DF, &2A, &7A, &CF, &28, &87, &EB, &54, &C2, &35, &AE, &2C, &B0 ; 90D8: DF 2A 7A... .*z
 EQUB &3A, &C9, &5E, &F9, &9A, &41, &EE, &A2, &5B, &1B, &E2, &AF, &83 ; 90E5: 3A C9 5E... :.^
 EQUS "^@)"                                                           ; 90F2: 5E 40 29    ^@)
 EQUB &19, &10, &0E, &14                                              ; 90F5: 19 10 0E... ...
 EQUS "!6Sw"                                                          ; 90F9: 21 36 53... !6S
 EQUB &A4, &D8, &15, &5B, &A8, &FE, &5D, &C5, &36, &B0, &33, &BF, &55 ; 90FD: A4 D8 15... ...
 EQUB &F4, &9E, &51, &0E, &D5, &A7, &83                               ; 910A: F4 9E 51... ..Q
 EQUS "j\Y`t"                                                         ; 9111: 6A 5C 59... j\Y
 EQUB &92, &BC, &F2, &34, &82, &DC, &43, &B7, &37, &C4, &5F, 7, &BD   ; 9116: 92 BC F2... ...
 EQUB &80, &51, &31, &1F, &1C                                         ; 9123: 80 51 31... .Q1
 EQUS "'Bl"                                                           ; 9128: 27 42 6C    'Bl
 EQUB &A5, &EF, &48, &B1, &2B, &B5, &50, &FD,   8,   8,   8,   8,   8 ; 912B: A5 EF 48... ..H
 EQUB   8,   8,   9,   9,   9,   9,   9,   9,   9, &0A, &0A, &0A, &0A ; 9138: 08 08 09... ...
 EQUB &0A, &0A, &0A, &0B, &0B, &0B, &0B, &0B, &0B, &0C, &0C, &0C, &0C ; 9145: 0A 0A 0A... ...
 EQUB &0C, &0D, &0D, &0D, &0D, &0D, &0D, &0E, &0E, &0E, &0E, &0F, &0F ; 9152: 0C 0D 0D... ...
 EQUB &0F, &0F, &0F, &10, &10, &10, &10, &11, &11, &11, &11, &12, &12 ; 915F: 0F 0F 0F... ...
 EQUB &12, &12, &13, &13, &13, &14, &14, &14, &14, &15, &15, &15, &16 ; 916C: 12 12 13... ...
 EQUB &16, &16, &17, &17, &17, &18, &18, &18, &19, &19, &1A, &1A, &1A ; 9179: 16 16 17... ...
 EQUB &1B, &1B, &1B, &1C, &1C, &1D, &1D, &1E, &1E, &1E, &1F, &1F      ; 9186: 1B 1B 1B... ...
 EQUS "  !!", '"', '"', "##$$%%&''(())*++,--.//0112344567789:;<==>"   ; 9192: 20 20 21...   !
 EQUS "?@ABCDEFGHIJKLNOPQRSUVWXZ[\^_`bcefhiklnoqstvxz{}"              ; 91C1: 3F 40 41... ?@A
 EQUB &7F, &81, &83, &85, &87, &89, &8B, &8D, &8F, &91, &93, &95, &97 ; 91F1: 7F 81 83... ...
 EQUB &99, &9C, &9E, &A0, &A2, &A5, &A7, &AA, &AC, &AF, &B1, &B4, &B6 ; 91FE: 99 9C 9E... ...
 EQUB &B9, &BC, &BF, &C1, &C4, &C7, &CA, &CD, &D0, &D3, &D6, &D9, &DC ; 920B: B9 BC BF... ...
 EQUB &DF, &E3, &E6, &E9, &ED, &F0, &F4, &F7, &FB, &FF,   2,   6, &0A ; 9218: DF E3 E6... ...
 EQUB &0E, &12, &16, &1A, &1E                                         ; 9225: 0E 12 16... ...
 EQUS '"', "&*/38<AE"                                                 ; 922A: 22 26 2A... "&*
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 9233: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 9240: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; 924D: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; 925A: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 9267: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &85 ; 9274: FF FF 00... ...
 EQUB &7E, &85, &8A, &85, &8B, &60, &A5, &85, &C5, &83, &90,   8, &D0 ; 9281: 7E 85 8A... ~..
 EQUB &19, &A5, &82, &C5, &80, &B0, &13, &A5, &85, &85, &5D, &A5, &82 ; 928E: 19 A5 82... ...
 EQUB &85, &5C, &A5, &80, &85, &7A, &A5, &83, &85, &7B, &4C, &C5, &92 ; 929B: 85 5C A5... .\.
 EQUB &A5, &83, &85, &5D, &A5, &80, &85, &5C, &A5, &82, &85, &7A, &A5 ; 92A8: A5 83 85... ...
 EQUB &85, &85, &7B,   5, &82, &F0, &C4, &A5, &85, &4C,   3, &93,   6 ; 92B5: 85 85 7B... ..{
 EQUB &82, &26, &85,   6, &80, &2A, &90, &F7, &6A, &66, &80, &85, &76 ; 92C2: 82 26 85... .&.
 EQUB &A5, &82, &85, &74, &A5, &80, &29, &FC, &85, &77, &A5, &85, &20 ; 92CF: A5 82 85... ...
 EQUB &4A, &0D, &A5, &86, &45, &88, &30, &0D, &A9,   0, &38, &E5, &8A ; 92DC: 4A 0D A5... J..
 EQUB &85, &8A, &A9,   0, &E5, &8B, &85, &8B, &A9, &40, &24, &86, &10 ; 92E9: 85 8A A9... ...
 EQUB   2, &A9, &C0, &18, &65, &8B, &85, &8B, &60,   6, &80, &26, &83 ; 92F6: 02 A9 C0... ...
 EQUB   6, &82, &2A, &90, &F7, &6A, &66, &82, &85, &76, &A5, &80, &85 ; 9303: 06 82 2A... ..*
 EQUB &74, &A5, &82, &29, &FC, &85, &77, &A5, &83, &20, &4A, &0D, &A5 ; 9310: 74 A5 82... t..
 EQUB &86, &45, &88, &10, &0D, &A9,   0, &38, &E5, &8A, &85, &8A, &A9 ; 931D: 86 45 88... .E.
 EQUB   0, &E5, &8B, &85, &8B, &A9,   0, &24, &88, &10,   2, &A9, &80 ; 932A: 00 E5 8B... ...
 EQUB &18, &65, &8B, &85, &8B, &60, &85, &86, &A8, &10, &0B, &A9,   0 ; 9337: 18 65 8B... .e.
 EQUB &38, &E5, &80, &85, &80, &A9,   0, &E5, &86, &85, &83, &A5, &7C ; 9344: 38 E5 80... 8..
 EQUB &85, &82, &A5, &7D, &85, &85, &A9,   0, &85, &88, &20, &87, &92 ; 9351: 85 82 A5... ...
 EQUB &A5, &8A, &38, &E9, &20, &85, &50, &A5, &8B, &FD, &40,   1,   8 ; 935E: A5 8A 38... ..8
 EQUS "JfPJfPJfPJfP("                                                 ; 936B: 4A 66 50... JfP
 EQUB &10, 2, 9, &F0, &85, &8D, &60, &8C, &AD, &93, &A5               ; 9378: 10 02 09... ...
 EQUS "~Ji"                                                           ; 9383: 7E 4A 69    ~Ji
 EQUB   0, &A8, &B9, 2, &3D, &85, &75, &A5, &5C, &85, &74, &A5, &5D   ; 9386: 00 A8 B9... ...
 EQUB &85                                                             ; 9393: 85          .
 EQUS "v J"                                                           ; 9394: 76 20 4A    v J
 EQUB &0F                                                             ; 9397: 0F          .
 EQUS "Fuft"                                                          ; 9398: 46 75 66... Fuf
 EQUB &A5, &74, &18, &65, &7A, &85, &7C, &A5                          ; 939C: A5 74 18... .t.
 EQUS "ue{"                                                           ; 93A4: 75 65 7B    ue{
 EQUB &85, &7D, &AC, &AD, &93, &60,   0, &AD, &EF, &93, &8D, &F2, &93 ; 93A7: 85 7D AC... .}.
 EQUB &AD, &F0, &93, &8D, &F3, &93, &AD, &F1, &93, &8D, &F4, &93, &0E ; 93B4: AD F0 93... ...
 EQUB &F2, &93, &2E, &F3, &93, &2E, &F4, &93, &0E, &F2, &93, &2E, &F3 ; 93C1: F2 93 2E... ...
 EQUB &93, &2E, &F4, &93, &AD, &EF, &93, &18, &6D, &F2, &93, &8D, &EF ; 93CE: 93 2E F4... ...
 EQUB &93, &AD, &F0, &93, &6D, &F3, &93, &8D, &F0, &93, &AD, &F1, &93 ; 93DB: 93 AD F0... ...
 EQUB &6D, &F4, &93, &8D, &F1, &93, &60,   1,   0,   0,   1,   0,   0 ; 93E8: 6D F4 93... m..
 EQUB &A9, &80, &D0,   2, &A9,   0, &8D, &5A, &94, &A9, &28, &8D, &59 ; 93F5: A9 80 D0... ...
 EQUB &94, &20, &AE, &93, &85, &22, &AD, &F0, &93, &85, &2A, &29, &1F ; 9402: 94 20 AE... . .
 EQUB &C9, &1E, &B0, &F0, &85, &23, &AD, &C2, &0C, &18, &65, &22, &85 ; 940F: C9 1E B0... ...
 EQUB &22, &AD, &C3, &0C                                              ; 941C: 22 AD C3... "..
 EQUS "e#0"                                                           ; 9420: 65 23 30    e#0
 EQUB   3, &38, &E9, &20, &C9, &FF, &D0, 8, &A5, &22, &C9, &40, &B0   ; 9423: 03 38 E9... .8.
 EQUB &22, &A9, &FF, &85, &23, &A5                                    ; 9430: 22 A9 FF... "..
 EQUS "****)"                                                         ; 9436: 2A 2A 2A... ***
 EQUB   3, &AA, &A0,   0, &BD, &8E, &22, &49, &FF, &31, &22, &1D, &5B ; 943B: 03 AA A0... ...
 EQUB &94, &2C, &5A, &94, &10,   3, &5D, &8E, &22, &91, &22, &CE, &59 ; 9448: 94 2C 5A... .,Z
 EQUB &94, &D0, &AB, &60,   0,   0, &40, &10,   4,   1, &A9, &1B, &8D ; 9455: 94 D0 AB... ...
 EQUB &59, &94, &20, &AE, &93, &29, &0F, &18, &6D, &CF, &94, &C9, &18 ; 9462: 59 94 20... Y.
 EQUB &90,   2, &E9, &18, &8D, &CF, &94, &18, &65, &95, &C9, &19, &90 ; 946F: 90 02 E9... ...
 EQUB   2, &E9, &19, &AA, &AD, &F0, &93, &29, &3F, &18, &6D, &D0, &94 ; 947C: 02 E9 19... ...
 EQUB &B0,   4, &C9, &50, &90,   2, &E9, &50, &8D, &D0, &94, &18, &7D ; 9489: B0 04 C9... ...
 EQUB   0, &3A, &85, &22, &85, &A1, &BD                               ; 9496: 00 3A 85... .:.
 EQUS " :i"                                                           ; 949D: 20 3A 69     :i
 EQUB 0, &85, &23, &18                                                ; 94A0: 00 85 23... ..#
 EQUS "}@:"                                                           ; 94A4: 7D 40 3A    }@:
 EQUB &85, &A2, &AD, &F1, &93, &0A                                    ; 94A7: 85 A2 AD... ...
 EQUS "**)"                                                           ; 94AD: 2A 2A 29    **)
 EQUB   3, &AA, &A0, &F0, &B1, &22, &3D,   0, &95, &1D, &5B, &94, &91 ; 94B0: 03 AA A0... ...
 EQUB &22, &91, &A1, &98, &38, &E9, &50, &A8, &C0, &B0, &D0, &EB, &CE ; 94BD: 22 91 A1... "..
 EQUB &59, &94, &D0, &96, &60,   0,   0, &FF,   0,   0, &FF, &FF,   0 ; 94CA: 59 94 D0... Y..
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 94D7: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 94E4: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &BF ; 94F1: FF 00 00... ...
 EQUB   0,   0, &3F, &CF, &F3, &FC, &C0, &30, &0C,   3, &A9,   0, &8D ; 94FE: 00 00 3F... ..?
 EQUB   5, &0C, &20, &79, &95, &AD, &0A, &0C, &85, &15, &A5, &15, &C9 ; 950B: 05 0C 20... ..
 EQUB &0F, &90, &11, &E9, &0F, &85, &15, &A9,   6, &20, &79, &95, &A9 ; 9518: 0F 90 11... ...
 EQUB   0, &20, &79, &95, &4C, &15, &95, &A5, &15, &C9,   3, &90, &11 ; 9525: 00 20 79... . y
 EQUB &E9,   3, &85, &15, &A9,   1, &20, &79, &95, &A9,   0, &20, &79 ; 9532: E9 03 85... ...
 EQUB &95, &4C, &2C, &95, &C9,   1, &90, &0A, &0A, &20, &79, &95, &18 ; 953F: 95 4C 2C... .L,
 EQUB &69,   1, &20, &79, &95, &A9,   0, &20, &79, &95, &AD,   5, &0C ; 954C: 69 01 20... i.
 EQUB &C9, &1D, &90, &F4, &A9,   7, &20, &79, &95, &A9,   8, &20, &79 ; 9559: C9 1D 90... ...
 EQUB &95, &AD,   5, &0C, &C9, &26, &90, &F4, &A9,   9, &20, &79, &95 ; 9566: 95 AD 05... ...
 EQUB &A9,   0, &20, &79, &95, &60, &48, &AE,   5, &0C, &18, &69, &F0 ; 9573: A9 00 20... ..
 EQUB &9D,   0, &7C, &EE,   5, &0C, &68, &60,   0, &35, &D5, &AD, &85 ; 9580: 9D 00 7C... ..|
 EQUB &5D, &F8, &F6, &F4, &F2, &F0,   2,   0,   0, &A2,   0, &A5, &95 ; 958D: 5D F8 F6... ]..
 EQUB &0A, &0A, &0A, &49, &FF, &38, &69, &FD, &4C, &AE, &95, &10,   2 ; 959A: 0A 0A 0A... ...
 EQUB &A2,   4, &18, &69, &28, &B0,   4, &C9, &FB, &90,   2, &E9, &C8 ; 95A7: A2 04 18... ...
 EQUB &C9, &33, &B0,   2, &69, &C8, &9D, &89, &95, &C9, &5B, &B0,   3 ; 95B4: C9 33 B0... .3.
 EQUB &8E, &94, &95, &CA, &D0, &DE, &AE, &94, &95, &8E, &88, &95, &BD ; 95C1: 8E 94 95... ...
 EQUB &89, &95, &8D, &12, &D0, &AD, &11, &D0, &29, &7F, &8D, &11, &D0 ; 95CE: 89 95 8D... ...
 EQUB &BD, &8E, &95, &8D, &18, &D0, &8A, &18, &69,   2, &C9,   5, &90 ; 95DB: BD 8E 95... ...
 EQUB   2, &E9,   5, &8D, &93, &95, &60, &AD, &0D, &DC, &AD, &0D, &DD ; 95E8: 02 E9 05... ...
 EQUS "h@xH"                                                          ; 95F5: 68 40 78... h@x
 EQUB &AD, &19, &D0, &10, &F1, &A9,   1, &8D, &19, &D0, &8A, &48, &98 ; 95F9: AD 19 D0... ...
 EQUB &48, &D8, &AD, &10, &9B, &F0, &31, &AE, &88, &95, &CA, &10,   2 ; 9606: 48 D8 AD... H..
 EQUB &A2,   4, &8E, &88, &95, &BD, &89, &95, &8D, &12, &D0, &AD, &11 ; 9613: A2 04 8E... ...
 EQUB &D0, &29, &7F, &8D, &11, &D0, &BD, &8E, &95, &8D, &18, &D0, &EC ; 9620: D0 29 7F... .).
 EQUB &93, &95, &F0, &0D, &AD, &4D, &0C, &10,   5, &A9,   4, &20, &61 ; 962D: 93 95 F0... ...
 EQUB &94, &4C, &B4, &96, &A5, &B3, &30, &F9, &A9, &80, &85, &B3, &CE ; 963A: 94 4C B4... .L.
 EQUB &DF, &0C, &10,   3, &EE, &DF, &0C, &A9,   3, &20, &C5, &FF, &20 ; 9647: DF 0C 10... ...
 EQUB &C2, &FF, &AD, &FC, &0C, &30, &55, &AD, &4E, &0C, &30, &46, &AD ; 9654: C2 FF AD... ...
 EQUB &72, &0C, &30, &2F, &AD, &C1, &0C, &F0,   5, &A9, &80, &8D, &D8 ; 9661: 72 0C 30... r.0
 EQUB &0C, &AD, &E5, &0C, &30, &0B, &AD, &D8, &0C, &30,   6, &20, &0C ; 966E: 0C AD E5... ...
 EQUB &13, &20, &35, &16, &AD, &E4, &0C, &30, &2C, &AD, &0B, &13, &F0 ; 967B: 13 20 35... . 5
 EQUB   5, &CE, &0B, &13, &D0, &22, &20, &9F, &11, &4C, &B0, &96, &A0 ; 9688: 05 CE 0B... ...
 EQUB &0D, &20, &63, &13, &A2,   2, &A9, &80, &9D, &E8, &0C, &CA, &10 ; 9695: 0D 20 63... . c
 EQUB &FA, &4C, &B0, &96, &AD, &4D, &0C, &10,   5, &A9,   4, &20, &61 ; 96A2: FA 4C B0... .L.
 EQUB &94, &A9,   0, &85, &B3, &68, &A8, &68, &AA, &68, &40, &F8,   8 ; 96AF: 94 A9 00... ...
 EQUB   8, &F8, &FF,   0, &A4,   8, &C0,   2, &B0, &46, &A5, &94, &18 ; 96BC: 08 F8 FF... ...
 EQUB &79, &2B, &99, &10,   4, &A9, &27, &D0,   6, &C9, &28, &90,   2 ; 96C9: 79 2B 99... y+.
 EQUB &A9,   0, &85, &94, &18, &79, &27, &99, &C9, &28, &90,   2, &E9 ; 96D6: A9 00 85... ...
 EQUB &28, &85, &96, &A5, &95, &85, &97, &2C, &5F, &0C, &10, &1A, &78 ; 96E3: 28 85 96... (..
 EQUB &AD,   0, &D0, &18, &79, &BA, &96, &8D,   0, &D0, &AD, &10, &D0 ; 96F0: AD 00 D0... ...
 EQUB &79, &BE, &96, &8D, &10, &D0, &58, &AD, &C6, &0C, &85, &9B, &4C ; 96FD: 79 BE 96... y..
 EQUB &44, &97, &A5, &95, &18, &79, &2B, &99, &10,   4, &A9, &18, &D0 ; 970A: 44 97 A5... D..
 EQUB   6, &C9, &19, &90,   2, &A9,   0, &85, &95, &18, &79, &27, &99 ; 9717: 06 C9 19... ...
 EQUB &C9, &19, &90,   2, &E9, &19, &85, &97, &A5, &94, &85, &96, &2C ; 9724: C9 19 90... ...
 EQUB &5F, &0C, &10, &0F, &AD,   1, &D0, &18, &79, &BA, &96, &8D,   1 ; 9731: 5F 0C 10... _..
 EQUB &D0, &AD, &C7, &0C, &85, &9C, &CE, &C1, &0C, &60, &A4,   8, &AD ; 973E: D0 AD C7... ...
 EQUB &95, &20, &18, &79, &2F, &99, &8D, &95, &20, &85, &62, &AD, &96 ; 974B: 95 20 18... . .
 EQUS " y3"                                                           ; 9758: 20 79 33     y3
 EQUB &99, &8D, &96, &20, &85, &63, &C0,   2, &B0, &52, &A5, &96, &0A ; 975B: 99 8D 96... ...
 EQUB &0A, &0A, &85, &92, &A9,   0, &2A, &85, &93, &A6, &97, &A9, &18 ; 9768: 0A 0A 85... ...
 EQUB &85, &98, &BD,   0, &3A, &18, &65, &92, &85, &64, &BD           ; 9775: 85 98 BD... ...
 EQUS " :e"                                                           ; 9780: 20 3A 65     :e
 EQUB &93, &85, &65, &20, &A2, &98, &BD, &40, &3A, &F0, &10, &18, &65 ; 9783: 93 85 65... ..e
 EQUB &65, &85, &65, &20, &A2, &98, &A5, &65, &38, &FD, &40, &3A, &85 ; 9790: 65 85 65... e.e
 EQUB &65, &A5, &62, &18, &69, &40, &85, &62, &A5, &63, &69,   1, &85 ; 979D: 65 A5 62... e.b
 EQUB &63, &E8, &E0, &19, &90,   2, &A2,   0, &C6, &98, &D0, &C1, &60 ; 97AA: 63 E8 E0... c..
 EQUB &A5, &96, &0A, &0A, &0A, &85, &92, &A9,   0, &2A, &85, &93, &A6 ; 97B7: A5 96 0A... ...
 EQUB &97, &A0,   0, &BD,   0, &3A, &18, &65, &92, &85, &64, &BD      ; 97C4: 97 A0 00... ...
 EQUS " :e"                                                           ; 97D0: 20 3A 65     :e
 EQUB &93, &85, &65, &BD, &40, &3A, &D0, &1E, &A9, &28, &38, &E5, &96 ; 97D3: 93 85 65... ..e
 EQUB &AA, &20, &70, &98, &A6, &96, &F0, &10, &A5, &64, &38, &E9, &40 ; 97E0: AA 20 70... . p
 EQUB &85, &64, &A5, &65, &E9,   1, &85                               ; 97ED: 85 64 A5... .d.
 EQUS "e p"                                                           ; 97F4: 65 20 70    e p
 EQUB &98, &60, &8D, &2B, &98, &18, &65, &65, &85, &9A, &A5, &64, &85 ; 97F7: 98 60 8D... .`.
 EQUB &99, &A9, &28, &38, &E5, &96, &AA, &20, &2C, &98, &A6, &96, &F0 ; 9804: 99 A9 28... ..(
 EQUB &18, &A5, &64, &38, &E9, &40, &85, &64, &85, &99, &A5, &65, &E9 ; 9811: 18 A5 64... ..d
 EQUB   1, &85, &65, &18, &6D, &2B, &98, &85, &9A, &20, &2C, &98, &60 ; 981E: 01 85 65... ..e
 EQUB   0, &B1, &62, &91, &64, &91, &99, &C8, &B1, &62, &91, &64, &91 ; 982B: 00 B1 62... ..b
 EQUB &99, &C8, &B1, &62, &91, &64, &91, &99, &C8, &B1, &62, &91, &64 ; 9838: 99 C8 B1... ...
 EQUB &91, &99, &C8, &B1, &62, &91, &64, &91, &99, &C8, &B1, &62, &91 ; 9845: 91 99 C8... ...
 EQUB &64, &91, &99, &C8, &B1, &62, &91, &64, &91, &99, &C8, &B1, &62 ; 9852: 64 91 99... d..
 EQUB &91, &64, &91, &99, &C8, &D0,   6, &E6, &63, &E6, &65, &E6, &9A ; 985F: 91 64 91... .d.
 EQUB &CA, &D0, &BD, &60, &B1, &62, &91, &64, &C8, &B1, &62, &91, &64 ; 986C: CA D0 BD... ...
 EQUB &C8, &B1, &62, &91, &64, &C8, &B1, &62, &91, &64, &C8, &B1, &62 ; 9879: C8 B1 62... ..b
 EQUB &91, &64, &C8, &B1, &62, &91, &64, &C8, &B1, &62, &91, &64, &C8 ; 9886: 91 64 C8... .d.
 EQUB &B1, &62, &91, &64, &C8, &D0,   4, &E6, &63, &E6, &65, &CA, &D0 ; 9893: B1 62 91... .b.
 EQUB &CF, &60, &A0,   0, &B1, &62, &91, &64, &C8, &B1, &62, &91, &64 ; 98A0: CF 60 A0... .`.
 EQUB &C8, &B1, &62, &91, &64, &C8, &B1, &62, &91, &64, &C8, &B1, &62 ; 98AD: C8 B1 62... ..b
 EQUB &91, &64, &C8, &B1, &62, &91, &64, &C8, &B1, &62, &91, &64, &C8 ; 98BA: 91 64 C8... .d.
 EQUB &B1, &62, &91, &64, &60, &A9,   0, &85, &96, &85, &97, &85, &94 ; 98C7: B1 62 91... .b.
 EQUB &85, &95, &20, &96, &95, &A9,   6, &8D, &27, &D0, &8D, &25, &D0 ; 98D4: 85 95 20... ..
 EQUB &20, &4C, &13, &20, &F6, &99, &A9, &19, &18, &65, &97, &AA, &BD ; 98E1: 20 4C 13...  L.
 EQUB &83, &3D, &85, &62, &BD, &B5, &3D, &85, &63, &20, &B7, &97, &E6 ; 98EE: 83 3D 85... .=.
 EQUB &97, &A6, &97, &E0, &19, &D0, &E5, &A2, &4F, &BD, &B0, &AB, &9D ; 98FB: 97 A6 97... ...
 EQUB &80, &47, &9D, &80, &4F, &9D, &80, &57, &9D, &80, &5F, &9D, &80 ; 9908: 80 47 9D... .G.
 EQUB &67, &CA, &10, &EB, &20, &56, &9A, &A9,   1, &8D, &27, &D0, &A9 ; 9915: 67 CA 10... g..
 EQUB   0, &8D, &25, &D0, &60, &27,   0,   0, &17,   1, &FF, &FF,   1 ; 9922: 00 8D 25... ..%
 EQUB   8, &F8, &C0, &40,   0, &FF, &FE,   1, &E1, &E1, &EB, &E0, &38 ; 992F: 08 F8 C0... ...
 EQUB &C0, &40,   0, &14, &F8,   4, &F4, &8D, &D1, &0C, &B9, &3B, &99 ; 993C: C0 40 00... .@.
 EQUB &8D, &95, &20, &B9, &37, &99, &8D, &96, &20, &60, &A9,   0, &20 ; 9949: 8D 95 20... ..
 EQUB &93, &29, &A0,   0, &B9, &65, &99, &85, &51, &B9, &67, &99, &85 ; 9956: 93 29 A0... .).
 EQUB &52, &60, &F0, &F0, &B0, &30, &A9,   2, &20, &93, &29, &A0,   1 ; 9963: 52 60 F0... R`.
 EQUB &D0, &E8, &20, &7F, &99, &A5,   9, &10,   3, &20, &AE, &99, &4C ; 9970: D0 E8 20... ..
 EQUB &F6, &99, &AE, &E8, &0C, &30, &15, &D0, &14, &AD, &C6, &0C, &18 ; 997D: F6 99 AE... ...
 EQUB &69,   1, &85, &9B, &C9, &90, &90,   4, &E9, &40, &86,   9, &8D ; 998A: 69 01 85... i..
 EQUB &C6, &0C, &60, &AD, &C6, &0C, &38, &E9,   1, &85, &9B, &C9, &10 ; 9997: C6 0C 60... ..`
 EQUB &B0,   4, &69, &40, &86,   9, &8D, &C6, &0C, &60, &A6, &0B, &BC ; 99A4: B0 04 69... ..i
 EQUB &40,   1, &AE, &EA, &0C, &30, &E1, &E0,   2, &D0, &1A, &AD, &C7 ; 99B1: 40 01 AE... @..
 EQUB &0C, &18, &69,   1, &85, &9C, &C9, &A0, &90, &0A, &CC, &4B, &11 ; 99BE: 0C 18 69... ..i
 EQUB &F0, &23, &38, &E9, &40, &86,   9, &8D, &C7, &0C, &60, &AD, &C7 ; 99CB: F0 23 38... .#8
 EQUB &0C, &38, &E9,   1, &85, &9C, &C9, &20, &B0, &0A, &CC, &4C, &11 ; 99D8: 0C 38 E9... .8.
 EQUB &F0,   9, &18, &69, &40, &86,   9, &8D, &C7, &0C, &60, &AD, &C7 ; 99E5: F0 09 18... ...
 EQUB &0C, &85, &9C, &60, &AD, &D7, &0C, &30, &34, &A9, &F9, &38, &E5 ; 99F2: 0C 85 9C... ...
 EQUB &9C, &8D,   1, &D0, &A9,   0, &8D, &30, &9A, &A5, &9B, &0A, &2E ; 99FF: 9C 8D 01... ...
 EQUB &30, &9A, &18, &69, &0E, &8D,   0, &D0, &AD, &30, &9A, &69,   0 ; 9A0C: 30 9A 18... 0..
 EQUB &8D, &30, &9A, &AD, &10, &D0, &29, &FE, &0D, &30, &9A, &8D, &10 ; 9A19: 8D 30 9A... .0.
 EQUB &D0, &AD, &15, &D0,   9,   1, &8D, &15, &D0, &60,   0, &3F, &CF ; 9A26: D0 AD 15... ...
 EQUB &F3, &FC, &40, &10,   4,   1, &80, &20,   8,   2,   0,   0,   0 ; 9A33: F3 FC 40... ..@
 EQUB &FB,   2,   2,   2,   2,   2, &FB,   0,   0,   0,   2,   2,   1 ; 9A40: FB 02 02... ...
 EQUB   0,   0,   0,   0,   0,   1,   2,   2, &80, &AD, &15, &D0, &29 ; 9A4D: 00 00 00... ...
 EQUB &FE, &8D, &15, &D0, &60,   8, &F8, &FF,   1, &C7, &39,   0, &FF ; 9A5A: FE 8D 15... ...
 EQUB &FF,   0, &FE,   1, &8D, &10, &9B, &AA                          ; 9A67: FF 00 FE... ...
 EQUS "0*x"                                                           ; 9A6F: 30 2A 78    0*x
 EQUB &AD,   2, &DD,   9,   3, &8D,   2, &DD, &AD,   0, &DD, &29, &FC ; 9A72: AD 02 DD... ...
 EQUB &8D,   0, &DD, &A9, &3B, &8D, &11, &D0, &A9, &38, &8D, &18, &D0 ; 9A7F: 8D 00 DD... ...
 EQUB &58, &AD,   0, &D8, &29,   7, &20, &FE, &9A, &A9, &64, &8D, &12 ; 9A8C: 58 AD 00... X..
 EQUB &D0, &60, &78, &AD,   2, &DD,   9,   3, &8D,   2, &DD, &AD,   0 ; 9A99: D0 60 78... .`x
 EQUB &DD, &29, &FC,   9,   2, &8D,   0, &DD, &A9, &1B, &8D, &11, &D0 ; 9AA6: DD 29 FC... .).
 EQUB &A9, &F0, &8D, &18, &D0, &58, &AD,   0, &D8,   9,   8, &20, &FE ; 9AB3: A9 F0 8D... ...
 EQUB &9A, &A9,   5, &8D, &26, &D0, &A9,   4, &85, &74, &A9,   0, &85 ; 9AC0: 9A A9 05... ...
 EQUB &70, &A9, &7C, &85, &71, &A0,   0, &98, &91, &70, &C8, &C0, &F0 ; 9ACD: 70 A9 7C... p.|
 EQUB &D0, &F8, &A5, &70, &18, &69, &F0, &85, &70, &A5, &71, &69,   0 ; 9ADA: D0 F8 A5... ...
 EQUB &85, &71, &C6, &74, &D0, &E5, &A2, &28, &8A, &9D, &98, &7F, &E8 ; 9AE7: 85 71 C6... .q.
 EQUB &E0, &50, &D0, &F7, &A9,   0, &8D, &E8, &7F, &60, &A2,   0, &9D ; 9AF4: E0 50 D0... .P.
 EQUB   0, &D8, &9D,   0, &D9, &9D,   0, &DA, &9D,   0, &DB, &CA, &D0 ; 9B01: 00 D8 9D... ...
 EQUB &F1, &60,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 9B0E: F1 60 00... .`.
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; 9B1B: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; 9B28: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 9B35: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 9B42: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; 9B4F: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; 9B5C: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 9B69: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 9B76: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; 9B83: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; 9B90: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 9B9D: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 9BAA: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; 9BB7: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; 9BC4: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; 9BD1: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; 9BDE: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; 9BEB: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0, &40, &FF, &FF, &B3, &90, &B2,   0, &13 ; 9BF8: 00 00 FF... ...
 EQUS "String too long"                                               ; 9C05: 53 74 72... Str
 EQUB   0, &20, &B2, &BD, &20, &20, &9E, &A8, &D0, &6A, &18, &86, &37 ; 9C14: 00 20 B2... . .
 EQUB &A0,   0, &B1,   4, &65, &36, &B0, &DA, &AA, &48, &A4, &36, &B9 ; 9C21: A0 00 B1... ...
 EQUB &FF,   5, &9D, &FF,   5, &CA, &88, &D0, &F6, &20, &CB, &BD, &68 ; 9C2E: FF 05 9D... ...
 EQUB &85, &36, &A6, &37, &98, &F0,   3, &20, &D1, &9D, &E0, &2B, &F0 ; 9C3B: 85 36 A6... .6.
 EQUB   5, &E0, &2D, &F0, &68, &60, &A8, &F0, &C4                     ; 9C48: 05 E0 2D... ..-
 EQUS "08 "                                                           ; 9C51: 30 38 20    08
 EQUB &CE, &9D, &A8, &F0                                              ; 9C54: CE 9D A8... ...
 EQUS "/0L"                                                           ; 9C58: 2F 30 4C    /0L
 EQUB &A0,   0, &18, &B1,   4, &65, &2A, &85, &2A, &C8, &B1,   4, &65 ; 9C5B: A0 00 18... ...
 EQUB &2B, &85, &2B, &C8, &B1,   4, &65, &2C, &85, &2C, &C8, &B1,   4 ; 9C68: 2B 85 2B... +.+
 EQUB &65, &2D, &85, &2D, &18, &A5,   4, &69,   4, &85,   4, &A9, &40 ; 9C75: 65 2D 85... e-.
 EQUB &90, &C1, &E6,   5, &B0, &BD, &4C, &0E, &8C, &20, &51, &BD, &20 ; 9C82: 90 C1 E6... ...
 EQUB &D1, &9D, &A8, &F0, &F4, &86, &27, &30,   3, &20, &BE, &A2, &20 ; 9C8F: D1 9D A8... ...
 EQUB &7E, &BD, &20,   0,   0, &1D                                    ; 9C9C: 7E BD 20... ~.
 EQUS "3DL^|"                                                         ; 9CA2: 33 44 4C... 3DL
 EQUB &88, &90, &98, &A0, 0, &1B                                      ; 9CA7: 88 90 98... ...
 EQUS "4CMf"                                                          ; 9CAD: 34 43 4D... 4CM
 EQUB &89, &94, &98, &9C, &A0, 3, 3, 0,   0,   2,   3,   0,   0,   0  ; 9CB1: 89 94 98... ...
 EQUB   0,   0,   0,   0,   0, 0, 0, 4, &E5, &2A, &85, &2A, &C8, &B1  ; 9CBF: 00 00 00... ...
 EQUS "GLKFG@EB@AD@A@DC@@CE@BEDABEFIEDHGDEIHDECFECDGCDCGFCKJFKGMLG"   ; 9CCD: 47 4C 4B... GLK
 EQUS "KNJKLMOLLONKLFJIFGHMGJPIJHQMHJNPJMQOMIPQHIOQPNO"               ; 9D08: 4B 4E 4A... KNJ
 EQUB &D4, &9D, &4C, &0E, &8C, &A8, &F0, &FA, &30, &DF, &A5, &2D, &C5 ; 9D37: D4 9D 4C... ..L
 EQUB &2C, &D0, &D6, &A8, &F0,   4, &C9, &FF, &D0, &CF                ; 9D44: 2C D0 D6... ,..
 EQUS "E+0"                                                           ; 9D4E: 45 2B 30    E+0
 EQUB &CB, &20, &1D, &9E, &86, &27, &A8, &F0, &DF, &30, &B5, &A5, &2D ; 9D51: CB 20 1D... . .
 EQUB &C5, &2C, &D0, &AC, &A8, &F0,   4, &C9, &FF, &D0, &A5           ; 9D5E: C5 2C D0... .,.
 EQUS "E+0"                                                           ; 9D69: 45 2B 30    E+0
 EQUB &A1, &A5                                                        ; 9D6C: A1 A5       ..
 EQUS "-H q"                                                          ; 9D6E: 2D 48 20... -H
 EQUB &AD, &A2                                                        ; 9D72: AD A2       ..
 EQUS "9 D"                                                           ; 9D74: 39 20 44    9 D
 EQUB &BE, &20, &EA, &BD                                              ; 9D77: BE 20 EA... . .
 EQUS "hE-"                                                           ; 9D7B: 68 45 2D    hE-
 EQUB &85                                                             ; 9D7E: 85          .
 EQUS "7 q"                                                           ; 9D7F: 37 20 71    7 q
 EQUB &AD, &A0, 0, &A2, 0, &84, &3F, &84                              ; 9D82: AD A0 00... ...
 EQUS "@F:f9"                                                         ; 9D8A: 40 46 3A... @F:
 EQUB &90, &15, &18, &98, &65, &2A, &A8, &8A, &65, &2B, &AA, &A5      ; 9D8F: 90 15 18... ...
 EQUS "?e,"                                                           ; 9D9B: 3F 65 2C    ?e,
 EQUB &85, &3F, &A5                                                   ; 9D9E: 85 3F A5    .?.
 EQUS "@e-"                                                           ; 9DA1: 40 65 2D    @e-
 EQUB &85, &40, 6                                                     ; 9DA4: 85 40 06    .@.
 EQUS "*&+&,&-"                                                       ; 9DA7: 2A 26 2B... *&+
 EQUB &A5, &39, 5, &3A, &D0, &D7, &84, &3D, &86, &3E, &A5, &37, 8     ; 9DAE: A5 39 05... .9.
 EQUB &A2                                                             ; 9DBB: A2          .
 EQUS "= V"                                                           ; 9DBC: 3D 20 56    = V
 EQUB &AF, &28, &10,   3, &20, &93, &AD, &A6, &27, &4C, &D4, &9D, &4C ; 9DBF: AF 28 10... .(.
 EQUB &3C, &9D, &20, &94, &BD, &20, &20, &9E, &E0, &2A, &F0, &F3, &E0 ; 9DCC: 3C 9D 20... <.
 EQUB &2F, &F0,   9, &E0, &83, &F0, &21, &CF, &31, &5F, &A1, &D9, &27 ; 9DD9: 2F F0 09... /..
 EQUB &57, &A9, &CB,   0, &35, &55, &AB, &C5, &3B, &52, &AE,   0, &EC ; 9DE6: 57 A9 CB... W..
 EQUB &14, &63, &9D, &C0, &40, &69, &97, &21, &DF,   0, &DA, &26, &5A ; 9DF3: 14 63 9D... .c.
 EQUB &A6, &F5, &0B, &40, &5A, &A6, &C0, &DA, &26, &5A, &A6, &F5, &0B ; 9E00: A6 F5 0B... ...
 EQUB &F8,   8, &E2, &1E, &5C, &A4, &E0, &20, &60, &A0, &E0, &20, &60 ; 9E0D: F8 08 E2... ...
 EQUB &A0,   0                                                        ; 9E1A: A0 00       ..
 EQUS " @`"                                                           ; 9E1C: 20 40 60     @`
 EQUB &80, &A0, &C0, &E0, 0, 0                                        ; 9E1F: 80 A0 C0... ...
 EQUS " @`"                                                           ; 9E25: 20 40 60     @`
 EQUB &80, &A0, &C0, &E0,   0, &59, &A7, &80, &72, &8E, &E1, &1F, &59 ; 9E28: 80 A0 C0... ...
 EQUB &A7, &D5, &F6, &0A, &2B, &FB,   5, &E9, &17, &DA, &26, &5A, &A6 ; 9E35: A7 D5 F6... ...
 EQUB &DA, &26, &5A, &A6, &F5, &0B, &40, &5A, &A6, &C0, &DA, &26, &5A ; 9E42: DA 26 5A... .&Z
 EQUB &A6, &F5, &0B, &53, &AD, &F8,   8, &E2, &1E, &DC, &24, &66, &9A ; 9E4F: A6 F5 0B... ...
 EQUB &E0, &20, &60, &A0, &D4, &EC, &14                               ; 9E5C: E0 20 60... . `
 EQUS ",Tl"                                                           ; 9E63: 2C 54 6C    ,Tl
 EQUB &94, &AC, &E0, &FD, &83, &A0, &E0, &FD, &83, &A0, 3             ; 9E66: 94 AC E0... ...
 EQUS " `}"                                                           ; 9E71: 20 60 7D     `}
 EQUB 3                                                               ; 9E74: 03          .
 EQUS " `}"                                                           ; 9E75: 20 60 7D     `}
 EQUB &E0, &20, &60, &A0, &E0, &20, &60, &A0, &A7, &20, &56, &A6, &A9 ; 9E78: E0 20 60... . `
 EQUB &FF, &D0, &9B, &20, &81, &A3, &20, &99, &A6, &D0, &DC, &98, &10 ; 9E85: FF D0 9B... ...
 EQUB   3, &20, &E4, &A3, &A2,   0, &A0,   0, &B9, &2A,   0, &48, &29 ; 9E92: 03 20 E4... . .
 EQUB &0F, &95                                                        ; 9E9F: 0F 95       ..
 EQUS "?hJJJJ"                                                        ; 9EA1: 3F 68 4A... ?hJ
 EQUB &E8, &95, &3F, &E8, &C8, &C0,   4, &D0, &EA, &CA, &F0, 4, &B5   ; 9EA7: E8 95 3F... ..?
 EQUB &3F, &F0, &F9, &B5, &3F, &C9, &0A, &90,   2, &69,   6           ; 9EB4: 3F F0 F9... ?..
 EQUS "i0 f"                                                          ; 9EBF: 69 30 20... i0
 EQUB &A0, &CA, &10, &F0, &60, &10, 7, &A9, &2D, &85                  ; 9EC3: A0 CA 10... ...
 EQUS ". f"                                                           ; 9ECD: 2E 20 66    . f
 EQUB &A0, &A5, &30, &C9, &81, &B0, &4E, &20, &F4, &A1, &C6, &49, &4C ; 9ED0: A0 A5 30... ..0
 EQUB &D1, &9E, &AE,   2,   4, &E0,   3, &90,   2, &A2,   0, &86, &37 ; 9EDD: D1 9E AE... ...
 EQUB &AD,   1,   4, &F0,   6, &C9, &0A, &B0,   6, &90,   6, &E0,   2 ; 9EEA: AD 01 04... ...
 EQUB &F0,   2, &A9, &0A, &85, &38, &85, &4E, &A9,   0, &85, &36, &85 ; 9EF7: F0 02 A9... ...
 EQUB &49, &24, &15, &30, &87, &98, &30,   3, &20, &BE, &A2, &20, &DA ; 9F04: 49 24 15... I$.
 EQUB &A1, &D0, &B4, &A5, &37, &D0,   5, &A9                          ; 9F11: A1 D0 B4... ...
 EQUS "0Lf"                                                           ; 9F19: 30 4C 66    0Lf
 EQUB &A0, &4C, &9C, &9F, &F0, &F0, &F0, &F0, &B8, &B8, &B8, &B8, &B8 ; 9F1C: A0 4C 9C... .L.
 EQUB &B8, &B8, &B8, &B8, &92, &92, &92, &92, &8A, &8B, &8B, &8B, &8B ; 9F29: B8 B8 B8... ...
 EQUB   8,   8,   8,   8, &83, &83, &95, &F0, &F0, &F0, &F0, &98, &98 ; 9F36: 08 08 08... ...
 EQUB &9B, &9B, &9B, &9B, &88, &88, &88, &88, &88, &88,   1,   1,   8 ; 9F43: 9B 9B 9B... ...
 EQUB   8,   5,   5, &F0, &F0, &F0, &F0, &C8, &C8, &C8, &C8, &C8, &C8 ; 9F50: 08 05 05... ...
 EQUB &C8, &C8, &C8, &C8, &C8, &C8, &78, &B0, &F0, &B0, &F0, &B0, &F0 ; 9F5D: C8 C8 C8... ...
 EQUB &B0, &F0, &F0, &F0, &F0, &BC, &BC, &BC, &8A, &8A,   1,   1, &88 ; 9F6A: B0 F0 F0... ...
 EQUB &8E, &8E, &88, &85, &85,   6,   6, &F0, &F0, &F0, &F0, &E0, &E0 ; 9F77: 8E 8E 88... ...
 EQUB &E0, &E0, &88, &88, &8B, &8B, &8B, &8B,   8,   8,   5,   5,   8 ; 9F84: E0 E0 88... ...
 EQUB   8,   2,   2, &11, &11, &18, &18                               ; 9F91: 08 02 02... ...
 EQUS "''''"                                                          ; 9F98: 27 27 27... '''
 EQUB &F0, &F0, &F0, &F0, &10, &10, &10, &10, &10, &10, &10, &10, &F0 ; 9F9C: F0 F0 F0... ...
 EQUB &F0, &F0, &F0                                                   ; 9FA9: F0 F0 F0    ...
 EQUS "pppp"                                                          ; 9FAC: 70 70 70... ppp
 EQUB &F0, &F0, &F0, &F0                                              ; 9FB0: F0 F0 F0... ...
 EQUS "pppp"                                                          ; 9FB4: 70 70 70... ppp
 EQUB &F0, &F0, &F0, &F0                                              ; 9FB8: F0 F0 F0... ...
 EQUS "pppp"                                                          ; 9FBC: 70 70 70... ppp
 EQUB &98, &D0, &23, &A5, &37, &C9, 2, &F0, 6, &A9, 1, &C0, &FF, &D0  ; 9FC0: 98 D0 23... ..#
 EQUB &17, &A9                                                        ; 9FCE: 17 A9       ..
 EQUS "0 f"                                                           ; 9FD0: 30 20 66    0 f
 EQUB &A0, &A9                                                        ; 9FD3: A0 A9       ..
 EQUS ". f"                                                           ; 9FD5: 2E 20 66    . f
 EQUB &A0, &A9, &30, &E6, &49, &F0, 5, &20, &66, &A0, &D0, &F7, &A9   ; 9FD8: A0 A9 30... ..0
 EQUB &80, &85                                                        ; 9FE5: 80 85       ..
 EQUS "N @"                                                           ; 9FE7: 4E 20 40    N @
 EQUB &A0, &C6, &4E, &D0, 5, &A9                                      ; 9FEA: A0 C6 4E... ..N
 EQUS ". f"                                                           ; 9FF0: 2E 20 66    . f
 EQUB &A0, &C6, &38, &D0, &F0, &A4, &37, &88, &F0, &18, &88, &F0, &11 ; 9FF3: A0 C6 38... ..8
 EQUB &A4, &36, &88, &B9,   0,   6, &C9, &30, &F0, &F8, &C9, &2E, &F0 ; A000: A4 36 88... .6.
 EQUB   1, &C8, &84, &36, &A5, &49, &F0, &2A, &A9                     ; A00D: 01 C8 84... ...
 EQUS "E f"                                                           ; A016: 45 20 66    E f
 EQUB &A0, &A5, &49, &10, &0A, &A9                                    ; A019: A0 A5 49... ..I
 EQUS "- f"                                                           ; A01F: 2D 20 66    - f
 EQUB &A0, &38, &A9, 0, &E5                                           ; A022: A0 38 A9... .8.
 EQUS "I R"                                                           ; A027: 49 20 52    I R
 EQUB &A0, &A5, &37, &F0, &10, &A9, &20, &A4, &49, &30, 3, &20, &66   ; A02A: A0 A5 37... ..7
 EQUB &A0, &E0,   0, &D0,   3, &4C, &66, &A0, &60, &A5                ; A037: A0 E0 00... ...
 EQUS "1JJJJ d"                                                       ; A041: 31 4A 4A... 1JJ
 EQUB &A0, &A5, &31, &29, &0F, &85, &31, &4C, &97, &A1, &A2, &FF, &38 ; A048: A0 A5 31... ..1
 EQUB &E8, &E9, &0A, &B0, &FB, &69, &0A, &48, &8A, &F0,   3, &14, &14 ; A055: E8 E9 0A... ...
 EQUB &1B, &1B, &1F, &1F                                              ; A062: 1B 1B 1F... ...
 EQUS "##* *004488"                                                   ; A066: 23 23 2A... ##*
 EQUB 0, &13, &13, &1D, &1D, &0C, &0C, &13, &13, &1C, &1C             ; A071: 00 13 13... ...
 EQUS " ****226**6", '"', '"', '"', '"', "@@??", '"', '"'             ; A07C: 20 2A 2A...  **
 EQUB &1F, &1F, &18, &18, &18, &18, &18, &18, &18, &18                ; A091: 1F 1F 18... ...
 EQUS "hhhhhhhh"                                                      ; A09B: 68 68 68... hhh
 EQUB 0                                                               ; A0A3: 00          .
 EQUS "pppppppp4DD"                                                   ; A0A4: 70 70 70... ppp
 EQUB &1A, &29, &29, &0C, &0C, &17, &17                               ; A0AF: 1A 29 29... .))
 EQUS ".66.::", '"', '"', "8888****226**6", '"', '"', '"', '"', "@"   ; A0B6: 2E 36 36... .66
 EQUS "@FF??", '"', '"'                                               ; A0D1: 40 46 46... @FF
 EQUB &13, &13, &18, &18, &B5, &B5, &B5, &B5, &91, &91, &91, &91, &91 ; A0D8: 13 13 18... ...
 EQUB &91, &91, &91, &C0, &88, &88, &C0, &C0, &88, &88, &C0, &88, &C0 ; A0E5: 91 91 91... ...
 EQUB &C0, &88, &88, &C0, &C0, &88, &C0, &C0, &C0, &C0, &C0, &C0, &C0 ; A0F2: C0 88 88... ...
 EQUB &C0,   3, &A3, &A5, &49, &30, &0B, &F0, &10, &20, &F4, &A1, &C6 ; A0FF: C0 03 A3... ...
 EQUB &49, &D0, &F9, &F0,   7, &20, &4D, &A2, &E6, &49, &D0, &F9, &20 ; A10C: 49 D0 F9... I..
 EQUB &5C, &A6, &38, &A9, &FF, &60, &A5, &32, &85, &2D, &29, &80,   5 ; A119: 5C A6 38... \.8
 EQUB &31, &D0, &CC, &A5, &35, &85, &2A, &A5, &34, &85, &2B, &A5, &33 ; A126: 31 D0 CC... 1..
 EQUB &85, &2C, &A9                                                   ; A133: 85 2C A9    .,.
 EQUS "@8` K"                                                         ; A136: 40 38 60... @8`
 EQUB &A1, &49, &FF, &38, &60, &C8, &B1, &19, &C9, &2D, &F0, &F2, &C9 ; A13B: A1 49 FF... .I.
 EQUB &2B, &D0,   3, &C8, &B1, &19, &C9, &3A, &B0, &22, &E9, &2F, &90 ; A148: 2B D0 03... +..
 EQUB &1E, &85, &4A, &C8, &B1, &19, &C9, &3A, &B0, &11, &E9, &2F, &90 ; A155: 1E 85 4A... ..J
 EQUB &0D, &C8, &85, &43, &A5, &4A, &0A, &0A, &65, &4A, &0A           ; A162: 0D C8 85... ...
 EQUS "eC`"                                                           ; A16D: 65 43 60    eC`
 EQUB &A5, &4A, &18, &60, &A9, 0, &18, &60, &A5                       ; A170: A5 4A 18... .J.
 EQUS "5eB"                                                           ; A179: 35 65 42    5eB
 EQUB &85, &35, &A5                                                   ; A17C: 85 35 A5    .5.
 EQUS "4eA"                                                           ; A17F: 34 65 41    4eA
 EQUB &85, &34, &A5                                                   ; A182: 85 34 A5    .4.
 EQUS "3e@"                                                           ; A185: 33 65 40    3e@
 EQUB &85, &33, &A5                                                   ; A188: 85 33 A5    .3.
 EQUS "2e?"                                                           ; A18B: 32 65 3F    2e?
 EQUB &85, &32, &A5                                                   ; A18E: 85 32 A5    .2.
 EQUS "1e>"                                                           ; A191: 31 65 3E    1e>
 EQUB &85                                                             ; A194: 85          .
 EQUS "1`H"                                                           ; A195: 31 60 48    1`H
 EQUB &A6, &34, &A5, &31, &48, &A5, &32, &48, &15, &14, &15, &99, &99 ; A198: A6 34 A5... .4.
 EQUB &A5, &A5, &91, &91, &99, &90, &90, &94, &94, &90, &90, &9C, &9C ; A1A5: A5 A5 91... ...
 EQUB &90, &15, &3C, &3C, &19, &19, &15, &15, &3D, &95, &94, &94, &95 ; A1B2: 90 15 3C... ..<
 EQUB &A8, &A8, &A8, &A8, &A8, &A9, &A8, &A8, &95, &A8, &94, &94, &15 ; A1BF: A8 A8 A8... ...
 EQUB &15, &29, &29, &15, &1D, &1D, &1D, &1D, &15, &15, &15, &15, &19 ; A1CC: 15 29 29... .))
 EQUB &19, &15, &18, &1C, &18, &1C, &18, &1C, &18, &1C, &14, &14, &14 ; A1D9: 19 15 18... ...
 EQUB &14, &18, &18, &18, &18, &15, &15, &15, &28, &28, &1C, &1C, &35 ; A1E6: 14 18 18... ...
 EQUB &BC, &BC, &B9, &14, &14, &18, &18, &18, &14, &14, &3D, &18, &18 ; A1F3: BC BC B9... ...
 EQUB &14, &14                                                        ; A200: 14 14       ..
 EQUS "<<55"                                                          ; A202: 3C 3C 35... <<5
 EQUB &15, &14, &14, &95, &A9, &95, &95, &95, &95, &94, &94, &95, &A8 ; A206: 15 14 14... ...
 EQUB &A8, &A8, &A8, &A8, &A8, &A9, &94, &94, &BC, &BC, &95, &15, &15 ; A213: A8 A8 A8... ...
 EQUB &14, &14, &1D, &1D, &1D, &1D, &15, &29, &29, &15, &29, &15      ; A220: 14 14 1D... ...
 EQUS ")<<<<==="                                                      ; A22C: 29 3C 3C... )<<
 EQUB &15, &15, &29, &3D, &15, &15, &29, &3D, &15, &15, &29, &3D, &1E ; A234: 15 15 29... ..)
 EQUB &A2                                                             ; A241: A2          .
 EQUS "F>f?f@fAfB`8"                                                  ; A242: 46 3E 66... F>f
 EQUB &A5, &30, &E9, 4, &85, &30, &B0, 2, &C6                         ; A24E: A5 30 E9... .0.
 EQUS "/ ?"                                                           ; A257: 2F 20 3F    / ?
 EQUB &A2, &20,   8, &A2, &20, &3F, &A2, &20, &42, &A2, &20, &42, &A2 ; A25A: A2 20 08... . .
 EQUB &20, &42, &A2, &20,   8, &A2, &A9,   0, &85, &3E, &A5, &31, &85 ; A267: 20 42 A2...  B.
 EQUB &3F, &A5, &32, &85, &40, &A5, &33, &85, &41, &A5, &34, &85, &42 ; A274: 3F A5 32... ?.2
 EQUB &A5                                                             ; A281: A5          .
 EQUS "5* "                                                           ; A282: 35 2A 20    5*
 EQUB   8, &A2, &A9,   0, &85, &3E, &85, &3F, &A5, &31, &85, &40, &A5 ; A285: 08 A2 A9... ...
 EQUB &32, &85, &41, &A5, &33, &85, &42, &A5                          ; A292: 32 85 41... 2.A
 EQUS "4* "                                                           ; A29A: 34 2A 20    4*
 EQUB 8, &A2, &A5, &32, &2A, &A5                                      ; A29D: 08 A2 A5... ...
 EQUS "1e5"                                                           ; A2A3: 31 65 35    1e5
 EQUB &85, &35, &90, &13, &E6, &34, &D0, &0F, &E6, &33, &D0, &0B, &E6 ; A2A6: 85 35 90... .5.
 EQUB &32, &D0,   7, &E6, &31, &D0,   3, &4C, &0B, &A2, &60, &A2,   0 ; A2B3: 32 D0 07... 2..
 EQUB &86, &35, &86, &2F, &A5, &2D, &10,   5, &20, &93, &AD, &A2, &FF ; A2C0: 86 35 86... .5.
 EQUB &86, &2E, &A5, &2A, &85, &34, &A5, &2B, &85, &33, &A5, &2C, &85 ; A2CD: 86 2E A5... ...
 EQUB &32, &A5, &2D, &85, &31, &A9, &B4, &B9, &BD, &C2, &C7, &CC, &D1 ; A2DA: 32 A5 2D... 2.-
 EQUB &D6, &DB, &E0, &E5, &E9, &ED, &F1, &F5, &F9, &FD,   1,   5,   9 ; A2E7: D6 DB E0... ...
 EQUB &0E, &12, &16, &1B                                              ; A2F4: 0E 12 16... ...
 EQUS " %*/48<AEIMQUZ^bgkosx}"                                        ; A2F8: 20 25 2A...  %*
 EQUB &82, &87, &8C, &91, &96, &9B, 0, 5, &0A, &0F, &14, &19, &1E     ; A30E: 82 87 8C... ...
 EQUS "#'+/37;?CGKOSW[_ch"                                            ; A31B: 23 27 2B... #'+
 EQUB &CD, &D2, &D6, &DA, &DE, &E2, &E7, &EB, &EF, &F4, &F8, &FC, 0   ; A32D: CD D2 D6... ...
 EQUB   4,   8, &0C, &10, &15, &19, &1D                               ; A33A: 04 08 0C... ...
 EQUS "!%)-2`eimrw|"                                                  ; A341: 21 25 29... !%)
 EQUB &81, &86, &8B, &8F, &93, &98, &9C, &A0, &A4, &A8, &AC, &B0, &B5 ; A34D: 81 86 8B... ...
 EQUB &B9, &BD, &C1, &C5, &CA, &CF, &D4, &D8, &DC, &E1, &E6, &EB, &F0 ; A35A: B9 BD C1... ...
 EQUB &F5, &FA                                                        ; A367: F5 FA       ..
 EQUS "mrw|"                                                          ; A369: 6D 72 77... mrw
 EQUB &81, &85, &89, &8D, &91, &96, &9B, &A0, &A5, &AA, &AF, &A0, &A5 ; A36D: 81 85 89... ...
 EQUB &AA, &AF, &A0, &A5, &AA, &AF,   6, &A9, &76, &D0,   2, &A9, &6C ; A37A: AA AF A0... ...
 EQUB &85, &4B, &A9,   4, &85, &4C, &A0,   0, &A5, &30, &91, &4B, &C8 ; A387: 85 4B A9... .K.
 EQUB &A5, &2E, &29, &80, &85, &2E, &A5, &31, &29, &7F,   5, &2E, &91 ; A394: A5 2E 29... ..)
 EQUB &4B, &A5, &32, &C8, &91, &4B, &A5, &33, &C8, &91, &4B, &A5, &34 ; A3A1: 4B A5 32... K.2
 EQUB &C8, &91                                                        ; A3AE: C8 91       ..
 EQUS "K` "                                                           ; A3B0: 4B 60 20    K`
 EQUB &F5, &A7, &A0,   4, &B1, &4B, &85, &34, &88, &B1, &4B, &85, &33 ; A3B3: F5 A7 A0... ...
 EQUB &88, &B1, &4B, &85, &32, &88, &B1, &4B, &85, &2E, &88, &B1, &4B ; A3C0: 88 B1 4B... ..K
 EQUB &85, &30, &84, &35, &84, &2F,   5, &2E,   5, &32,   5, &33,   5 ; A3CD: 85 30 84... .0.
 EQUB &34, &F0,   4, &A5, &2E,   9, &80, &85                          ; A3DA: 34 F0 04... 4..
 EQUS "1` "                                                           ; A3E2: 31 60 20    1`
 EQUB &FE, &A3, &A5, &31, &85, &2D, &A5, &32, &85, &2C, &A5, &33, &85 ; A3E5: FE A3 A5... ...
 EQUB &2B, &A5, &34, &85                                              ; A3F2: 2B A5 34... +.4
 EQUS "*` "                                                           ; A3F6: 2A 60 20    *`
 EQUB &1E, &A2, &4C, &86, &A6, &A5, &30, &10, &F6, &20, &53, &A4, &20 ; A3F9: 1E A2 4C... ..L
 EQUB &DA, &A1, &D0, &32, &F0, &5C, &A5, &30, &C9, &A0, &B0, &54, &C9 ; A406: DA A1 D0... ...
 EQUB &99, &B0, &26, &69,   8, &85, &30, &A5, &40, &85, &41, &A5, &3F ; A413: 99 B0 26... ..&
 EQUB &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6 ; A420: A6 A6 A6... ...
 EQUB &A6, &A6, &A6, &A6, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7 ; A42D: A6 A6 A6... ...
 EQUB &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7 ; A43A: A7 A7 A7... ...
 EQUB &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7, &A7 ; A447: A7 A7 A7... ...
 EQUB &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6 ; A454: A6 A6 A6... ...
 EQUB &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &9C ; A461: A6 A6 A6... ...
 EQUB &9C, &9C, &9C, &9C, &9C, &9C, &9C, &9C, &9C, &9C, &9C, &9D, &9D ; A46E: 9C 9C 9C... ...
 EQUB &9D, &9D, &9D, &9D, &9D, &9D, &9D, &9D, &9D, &9D, &9D, &A5, &A5 ; A47B: 9D 9D 9D... ...
 EQUB &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5 ; A488: A5 A5 A5... ...
 EQUB &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A5 ; A495: A5 A5 A5... ...
 EQUB &A5, &A5, &A5, &A5, &A5, &A5, &A5, &A6, &A6, &A6, &A6, &A6, &A6 ; A4A2: A5 A5 A5... ...
 EQUB &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6, &A6 ; A4AF: A6 A6 A6... ...
 EQUB &A6, &A6, &A6, &A6, &D0,   4, &E6, &31, &F0, &8A                ; A4BC: A6 A6 A6... ...
 EQUS "` l"                                                           ; A4C6: 60 20 6C    ` l
 EQUB &A4, &20, &B6, &A4, &4C, &6C, &A4, &20, &FD, &A4, &4C, &7E, &AD ; A4C9: A4 20 B6... . .
 EQUB &20, &4E, &A3, &20, &8D, &A3, &A5, &3B, &85, &2E, &A5, &3C, &85 ; A4D6: 20 4E A3...  N.
 EQUB &2F, &A5, &3D, &85, &30, &A5, &3E, &85, &31, &A5, &3F, &85, &32 ; A4E3: 2F A5 3D... /.=
 EQUB &A5, &40, &85, &33, &A5, &41, &85, &34, &A5, &42, &85           ; A4F0: A5 40 85... .@.
 EQUS "5` ~"                                                          ; A4FB: 35 60 20... 5`
 EQUB &AD, &20, &4E, &A3, &F0, &F7, &20, &0B, &A5, &4C, &5C, &A6, &20 ; A4FF: AD 20 4E... . N
 EQUB &DA, &A1, &F0, &CC, &A0,   0, &38, &A5, &30, &E5, &3D, &F0, &77 ; A50C: DA A1 F0... ...
 EQUB &90, &37, &C9, &25, &B0, &DD                                    ; A519: 90 37 C9... .7.
 EQUS "H)8"                                                           ; A51F: 48 29 38    H)8
 EQUB &F0, &19                                                        ; A522: F0 19       ..
 EQUS "JJJ"                                                           ; A524: 4A 4A 4A    JJJ
 EQUB &AA, &A5, &41, &85, &42, &A5, &40, &85, &41, &A5, &3F, &85, &40 ; A527: AA A5 41... ..A
 EQUB &A5, &3E, &85, &3F, &84, &3E, &CA, &D0, &EB, &68, &29,   7, &F0 ; A534: A5 3E 85... .>.
 EQUB &4E, &AA                                                        ; A541: 4E AA       N.
 EQUS "F>f?f@fAfB"                                                    ; A543: 46 3E 66... F>f
 EQUB &CA, &D0, &F3, &F0, &3E, &38, &A5, &3D, &E5, &30, &C9, &25, &B0 ; A54D: CA D0 F3... ...
 EQUB &81                                                             ; A55A: 81          .
 EQUS "H)8"                                                           ; A55B: 48 29 38    H)8
 EQUB &F0, &19                                                        ; A55E: F0 19       ..
 EQUS "TPQUTQNUQTOPTOSRNOCGFBC@DGC@BFEABAED@AGLKFGDMGDFJEFEIHDEGML"   ; A560: 54 50 51... TPQ
 EQUS "GFKJFDHMDEJIEMQLMKPJKLQPKLMNQMJPOJHNMHIJOIIONHIY[ZXYU]\TUNX"   ; A59B: 47 46 4B... GFK
 EQUS "UNTYOTRVXNROYWSOWYXVWSWVRS[\]Z[XZ]UXT\[YT>HONIHINMJIJMLKJAE"   ; A5D6: 55 4E 54... UNT
 EQUS "D@ABFEAB@DGC@CGFBCHPOHIPHIJPIJKPJKLPKLMPLMNPMNOPNOA@GACBACE"   ; A611: 44 40 41... D@A
 EQUS "DCEGFEGAB@ACDBCEFDEG@FGAGECA@BDF@AFE@ABHGABCJIBC@DKC@@ED@AG"   ; A64C: 44 43 45... DCE
 EQUS "FABIHBCKJCFGHIFFIJEFEJKDE@DGC@BFEABAED@AEFGDEKJHLKJIHJTSRUT"   ; A687: 46 41 42... FAB
 EQUS "@DGC@BFEABCGFBCAED@AHMPLHKONJKLPOKLJ\IJI\HIJN\JH\MHNQ\N\QM\"   ; A6C2: 40 44 47... @DG
 EQUS "OQNOMQPMPQOPSZ[RSR[URTZST[VYU[TXWZTUYXTUWXYVWZWV[ZCHGBC@IC@"   ; A6FD: 4F 51 4E... OQN
 EQUS "BFABAED@ACIHCBGFBAFEA@DI@IMHIHMLGHGLFGFKEFEKJDEDJIDIJMIFLKF"   ; A738: 42 46 41... BFA
 EQUS "KONJKMUTLMJRUMJLTSKLSTURSQSRPQNPRJNKSQOKOQPNO"                 ; A773: 4B 4F 4E... KON
 EQUB &85, &32, &A5, &43, &85                                         ; A7A0: 85 32 A5... .2.
 EQUS "1LY"                                                           ; A7A5: 31 4C 59    1LY
 EQUB &A6, 0, &15                                                     ; A7A8: A6 00 15    ...
 EQUS "-ve root"                                                      ; A7AB: 2D 76 65... -ve
 EQUB   0, &20, &FA, &92, &20, &DA, &A1, &F0, &2A, &30, &EB, &20, &85 ; A7B3: 00 20 FA... . .
 EQUB &A3, &A5                                                        ; A7C0: A3 A5       ..
 EQUS "0Ji@"                                                          ; A7C2: 30 4A 69... 0Ji
 EQUB &85, &30, &A9,   5, &85, &4A, &20, &ED, &A7, &20, &8D, &A3, &A9 ; A7C6: 85 30 A9... .0.
 EQUB &6C, &85, &4B, &20, &AD, &A6, &A9, &71, &85, &4B, &20,   0, &A5 ; A7D3: 6C 85 4B... l.K
 EQUB &C6, &30, &C6, &4A, &D0, &E9, &A9, &FF, &60, &A9, &7B, &D0, &0A ; A7E0: C6 30 C6... .0.
 EQUB &A9, &71, &D0,   6, &A9, &76, &D0,   2, &A9, &6C, &85, &4B, &A9 ; A7ED: A9 71 D0... .q.
 EQUB   4, &85                                                        ; A7FA: 04 85       ..
 EQUS "L` "                                                           ; A7FC: 4C 60 20    L`
 EQUB &FA, &92, &20, &DA, &A1, &F0, 2, &10, &0C, 0, &16               ; A7FF: FA 92 20... ..
 EQUS "Log range"                                                     ; A80A: 4C 6F 67... Log
 EQUB   0, &20, &53, &A4, &A0, &80, &84, &3B, &84, &3E, &C8, &84, &3D ; A813: 00 20 53... . S
 EQUB &A6, &30, &F0,   6, &A5, &31, &C9, &B5, &90,   2, &E8, &88, &8A ; A820: A6 30 F0... .0.
 EQUB &48, &84, &30, &20,   5, &A5, &A9, &7B, &20, &87, &A3, &A9, &73 ; A82D: 48 84 30... H.0
 EQUB &A0, &A8, &20, &97, &A8, &20, &E9, &A7, &20, &56, &A6, &20, &56 ; A83A: A0 A8 20... ..
 EQUB &A6, &20,   0, &A5, &20, &85, &A3, &68, &38, &E9, &81, &20, &ED ; A847: A6 20 00... . .
 EQUB &A2, &A9, &6E, &85, &4B, &A9, &A8, &85                          ; A854: A2 A9 6E... ..n
 EQUS "L V"                                                           ; A85C: 4C 20 56    L V
 EQUB &A6, &20, &F5, &A7, &20,   0, &A5, &A9, &FF, &60, &7F, &5E, &5B ; A85F: A6 20 F5... . .
 EQUB &D8, &AA, &80, &31, &72, &17, &F8,   6, &7A, &12, &38, &A5, &0B ; A86C: D8 AA 80... ...
 EQUB &88, &79, &0E, &9F, &F3, &7C, &2A, &AC, &3F, &B5, &86, &34,   1 ; A879: 88 79 0E... .y.
 EQUB &A2, &7A, &7F, &63, &8E, &37, &EC, &82, &3F, &FF, &FF, &C1, &7F ; A886: A2 7A 7F... .z.
 EQUB &FF, &FF, &FF, &FF, &85, &4D, &84, &4E, &20, &85, &A3, &A0,   0 ; A893: FF FF FF... ...
 EQUB &B1, &4D, &85, &48, &E6, &4D, &D0,   2, &E6, &4E, &A5, &4D, &85 ; A8A0: B1 4D 85... .M.
 EQUB &4B, &A5, &4E, &85, &4C, &20, &B5, &A3, &20, &F5, &A7, &20, &AD ; A8AD: 4B A5 4E... K.N
 EQUB &A6, &18, &A5, &4D, &69,   5, &85, &4D, &85, &4B, &A5, &4E, &69 ; A8BA: A6 18 A5... ...
 EQUB   0, &85, &4E, &85, &4C, &20,   0, &A5, &C6, &48, &D0, &E2, &60 ; A8C7: 00 85 4E... ..N
 EQUB &20, &DA, &A8, &4C, &27, &A9, &20, &FA, &92, &20, &DA, &A1, &10 ; A8D4: 20 DA A8...  ..
 EQUB   8                                                             ; A8E1: 08          .
 EQUS "F. "                                                           ; A8E2: 46 2E 20    F.
 EQUB &EA, &A8, &4C, &16, &A9, &20, &81, &A3, &20, &B1, &A9, &20, &DA ; A8E5: EA A8 4C... ..L
 EQUB &A1, &F0,   9, &20, &F1, &A7, &20, &AD, &A6, &4C, &0A, &A9, &20 ; A8F2: A1 F0 09... ...
 EQUB &55, &AA, &20, &B5, &A3, &A9, &FF, &60, &20, &FA, &92, &20, &DA ; A8FF: 55 AA 20... U.
 EQUB &A1, &F0, &F5, &10, &0A                                         ; A90C: A1 F0 F5... ...
 EQUS "F. "                                                           ; A911: 46 2E 20    F.
 EQUB &1B, &A9, &A9, &80, &85, &2E, &60, &A5, &30, &C9, &81, &90, &15 ; A914: 1B A9 A9... ...
 EQUB &20, &A5, &A6, &20, &36, &A9, &20, &48, &AA, &20,   0, &A5, &20 ; A921: 20 A5 A6...  ..
 EQUB &4C, &AA, &20,   0, &A5, &4C, &7E, &AD, &A5, &30, &C9, &73, &90 ; A92E: 4C AA 20... L.
 EQUB &C8, &20, &81, &A3, &20, &53, &A4, &A9, &80, &85, &3D, &85, &3E ; A93B: C8 20 81... . .
 EQUB &85, &3B, &20,   5, &A5, &A9, &5A, &A0, &A9, &20, &97, &A8, &20 ; A948: 85 3B 20... .;
 EQUB &D1, &AA, &A9, &FF, &60,   9, &85, &A3, &59, &E8, &67, &80, &1C ; A955: D1 AA A9... ...
 EQUB &9D,   7, &36, &80, &57, &BB, &78, &DF, &80, &CA, &9A, &0E, &83 ; A962: 9D 07 36... ..6
 EQUB &84, &8C, &BB, &CA, &6E, &81, &95, &96,   6, &DE, &81, &0A, &C7 ; A96F: 84 8C BB... ...
 EQUB &6C, &52, &7F, &7D, &AD, &90, &A1, &82, &FB                     ; A97C: 6C 52 7F... lR.
 EQUS "bW/"                                                           ; A985: 62 57 2F    bW/
 EQUB &80                                                             ; A988: 80          .
 EQUS "mc8, "                                                         ; A989: 6D 63 38... mc8
 EQUB &FA, &92, &20, &D3, &A9, &E6, &4A, &4C, &9E, &A9, &20, &FA, &92 ; A98E: FA 92 20... ..
 EQUB &20, &D3, &A9, &A5, &4A, &29,   2, &F0,   6, &20, &AA, &A9, &4C ; A99B: 20 D3 A9...  ..
 EQUB &7E, &AD, &46, &4A, &90, &15, &20, &C3, &A9, &20, &85, &A3, &20 ; A9A8: 7E AD 46... ~.F
 EQUB &56, &A6, &20, &8D, &A3, &20, &99, &A6, &20, &D0, &A4, &4C, &B7 ; A9B5: 56 A6 20... V.
 EQUB &A7, &20, &81, &A3, &20, &56, &A6, &A9, &72, &A0, &AA, &20, &97 ; A9C2: A7 20 81... . .
 EQUB &A8, &4C, &D1, &AA, &A5, &30, &C9, &98, &B0, &5F, &20, &85, &A3 ; A9CF: A8 4C D1... .L.
 EQUB &20, &55, &AA, &20, &4E, &A3, &A5, &2E, &85, &3B, &C6, &3D, &20 ; A9DC: 20 55 AA...  U.
 EQUB   5, &A5, &20, &E7, &A6, &20, &FE, &A3, &A5, &34, &85, &4A,   5 ; A9E9: 05 A5 20... ..
 EQUB &33,   5, &32,   5, &31, &F0, &38, &A9, &A0, &85, &30, &A0,   0 ; A9F6: 33 05 32... 3.2
 EQUB &84, &35, &A5, &31, &85, &2E, &10,   3, &20, &6C, &A4, &20,   3 ; AA03: 84 35 A5... .5.
 EQUB &A3, &20, &7D, &A3, &20, &48, &AA, &20, &56, &A6, &20, &F5, &A7 ; AA10: A3 20 7D... . }
 EQUB &20,   0, &A5, &20, &8D, &A3, &20, &ED, &A7, &20, &B5, &A3, &20 ; AA1D: 20 00 A5...  ..
 EQUB &4C, &AA, &20, &56, &A6, &20, &F5, &A7, &4C,   0, &A5, &4C, &B2 ; AA2A: 4C AA 20... L.
 EQUB &A3,   0, &17                                                   ; AA37: A3 00 17    ...
 EQUS "Accuracy l,"                                                   ; AA3A: 41 63 63... Acc
 EQUB &0F, &0C, &30, &1E, &C9, &20, &90, &1A, &C9, &7F, &B0, &16, &8D ; AA45: 0F 0C 30... ..0
 EQUB &96, &AA, &8D, &A1, &AA, &8A, &48, &A2, &16, &BD, &96, &AA, &20 ; AA52: 96 AA 8D... ...
 EQUB &EE, &FF, &CA, &10, &F7, &68, &AA, &60, &4C, &EE, &FF, &C9, &19 ; AA5F: EE FF CA... ...
 EQUB &F0,   7, &4C, &44, &AA, &C8, &B9, &96, &AA, &20, &EE, &FF, &CE ; AA6C: F0 07 4C... ..L
 EQUB &83, &AA, &D0, &F4, &A9,   6, &8D, &83, &AA, &60,   6, &17, &1D ; AA79: 83 AA D0... ...
 EQUS "09NW]`gnuz"                                                    ; AA86: 30 39 4E... 09N
 EQUB &7F, &86, &90, &A2, &A8, &AC, &43,   2,   0, &12,   0,   4,   0 ; AA90: 7F 86 90... ...
 EQUB   0,   0, &19,   8, &43,   3,   0, &12, &FF, &FC,   0,   0,   0 ; AA9D: 00 00 19... ...
 EQUB &19, &7F, &20, &D2, &D4, &D9, &11, &81, &FF, &D4, &D7, &D7, &D8 ; AAAA: 19 7F 20... ..
 EQUB &CF, &D5                                                        ; AAB7: CF D5       ..
 EQUS " NUMBER?"                                                      ; AAB9: 20 4E 55...  NU
 EQUB   4, &1F, 5, &15, &FF, &D2, &CF, &D6, &3F, 4, &1F, 3, &15, &FF  ; AAC1: 04 1F 05... ...
 EQUB &D2, &CF                                                        ; AACF: D2 CF       ..
 EQUS "WRONG SECRET CODE"                                             ; AAD1: 57 52 4F... WRO
 EQUB &C8, &FF, &D3, &D1, &D9, &CF,   9,   9, &D5, 9, &FF, &CF, &D6   ; AAE2: C8 FF D3... ...
 EQUB &D0, &D5,   9, &FF, &D4, &D9, &FF, &1F,   1, 2, &FF,   0,   0   ; AAEF: D0 D5 09... ...
 EQUB   0, &1F,   3,   4, &FF,   0,   0,   0, &1F, 3, &18, &FF,   0   ; AAFC: 00 1F 03... ...
 EQUB   0,   0,   5, &12,   0, &80, &FF,   5, &12, 0, &81, &FF, &1F   ; AB09: 00 00 05... ...
 EQUB   1, &15, &FF,   0,   0,   0                                    ; AB16: 01 15 FF... ...
 EQUS "LANDSCAPE"                                                     ; AB1C: 4C 41 4E... LAN
 EQUB &FF                                                             ; AB25: FF          .
 EQUS "SECRET ENTRY CODE"                                             ; AB26: 53 45 43... SEC
 EQUB &FF                                                             ; AB37: FF          .
 EQUS "     "                                                         ; AB38: 20 20 20...
 EQUB &FF                                                             ; AB3D: FF          .
 EQUS "   "                                                           ; AB3E: 20 20 20
 EQUB &FF                                                             ; AB41: FF          .
 EQUS "PRESS ANY KEY"                                                 ; AB42: 50 52 45... PRE
 EQUB &FF, &C8,   8, &24, &CF, &24, &C8, &14, &30, &CF, &30, &C8, &1C ; AB4F: FF C8 08... ...
 EQUB &38, &CF, &38, &C8,   0, &1C, &CF, &1C, &C8,   8, &24, &24, &FF ; AB5C: 38 CF 38... 8.8
 EQUB &C8,   8, &24, &CF, &24, &C8, &14, &30, &CF, &30, &C8, &10, &2C ; AB69: C8 08 24... ..$
 EQUB &CF, &2C, &C8,   0, &1C, &CF, &1C, &C8,   8, &24, &24, &FF, &CD ; AB76: CF 2C C8... .,.
 EQUB   8                                                             ; AB83: 08          .
 EQUS "$@D"                                                           ; AB84: 24 40 44    $@D
 EQUB &DA, &54, &C9                                                   ; AB87: DA 54 C9    .T.
 EQUS "hTD@$"                                                         ; AB8A: 68 54 44... hTD
 EQUB &D6,   8, &FF, &C9,   8, &24, &D6, &24, &C9,   0, &1C, &CE, &1C ; AB8F: D6 08 FF... ...
 EQUB &C9, &1C, &38, &CF, &38, &C9, &14, &30, &D0, &30, &C9, &10, &1C ; AB9C: C9 1C 38... ..8
 EQUB &D3, &1C, &C9,   8, &24, &24, &FF                               ; ABA9: D3 1C C9... ...
 EQUS "UUUUUUUU}U"                                                    ; ABB0: 55 55 55... UUU
 EQUB 0, &14                                                          ; ABBA: 00 14       ..
 EQUS "AAUU]]nn"                                                      ; ABBC: 41 41 55... AAU
 EQUB &EE                                                             ; ABC4: EE          .
 EQUS "YUUUUUU"                                                       ; ABC5: 59 55 55... YUU
 EQUB &D5                                                             ; ABCC: D5          .
 EQUS "UUUUUj"                                                        ; ABCD: 55 55 55... UUU
 EQUB &A6, &95, &95                                                   ; ABD3: A6 95 95    ...
 EQUS "UUUUU"                                                         ; ABD6: 55 55 55... UUU
 EQUB &95, &95, &95                                                   ; ABDB: 95 95 95    ...
 EQUS "UU}U"                                                          ; ABDE: 55 55 7D... UU}
 EQUB &FF, &D7                                                        ; ABE2: FF D7       ..
 EQUS "}}UUVVVVVVUU"                                                  ; ABE4: 7D 7D 55... }}U
 EQUB &AA                                                             ; ABF0: AA          .
 EQUS "UUUU"                                                          ; ABF1: 55 55 55... UUU
 EQUB &AA, &55, &55, &95, &95, &95, &95, &95, &95, &55, &55,   0, &81 ; ABF5: AA 55 55... .UU
 EQUB &94,   0, &30, &A8, &0C, &80,   0, &41, &94,   0, &1E, &A1, &0C ; AC02: 94 00 30... ..0
 EQUB &80,   0, &81, &DF, &E0, &64,   8, &FF, &80,   1, &21, &0B, &2B ; AC0F: 80 00 81... ...
 EQUB &22,   8, &3E,   0,   1, &21, &DA, &8B, &22,   8, &14,   7,   2 ; AC1C: 22 08 3E... ".>
 EQUB &41,   8,   0, &90,   8, &14, &0E,   0, &81,   2,   0, &9A, &98 ; AC29: 41 08 00... A..
 EQUB   1, &80, &99,   0,   6, &A5, &19, &48, &A5, &1A,   2,   1, &FF ; AC36: 01 80 99... ...
 EQUB   0,   1,   1,   8,   1,   6, &FA,   0,   1,   1,   0, &82,   1 ; AC43: 00 01 01... ...
 EQUB &FF,   0,   2,   1,   7, &F0, &0F, &C9, &2B, &D0,   3, &20, &8C ; AC50: FF 00 02... ...
 EQUB &8A, &C6, &1B, &20, &7B, &A0, &4C, &73, &AC, &20, &8C, &8A, &C6 ; AC5D: 8A C6 1B... ...
 EQUB &1B, &20, &7B, &A0, &90,   3, &20, &8F, &AD, &85                ; AC6A: 1B 20 7B... . {
 EQUS "'L#"                                                           ; AC74: 27 4C 23    'L#
 EQUB &AC, &20, &EC, &AD, &F0, &1E, &10, &1B, &A5, 0, 3, 6, 9, &0D    ; AC77: AC 20 EC... . .
 EQUB &10, &13, &16, &19, &1C, &1F                                    ; AC85: 10 13 16... ...
 EQUS '"', "&),/258;>ADGJMPSVY\_behkmpsvy{~"                          ; AC8B: 22 26 29... "&)
 EQUB &81, &84, &86, &89, &8C, &8E, &91, &93, &96, &98, &9B, &9D, &A0 ; ACAB: 81 84 86... ...
 EQUB &A2, &A5, &A7, &AA, &AC, &AE, &B1, &B3, &B5, &B7, &B9, &BC, &BE ; ACB8: A2 A5 A7... ...
 EQUB &C0, &C2, &C4, &C6, &C8, &CA, &CC, &CE, &CF, &D1, &D3, &D5, &D7 ; ACC5: C0 C2 C4... ...
 EQUB &D8, &DA, &DC, &DD, &DF, &E0, &E2, &E3, &E5, &E6, &E7, &E9, &EA ; ACD2: D8 DA DC... ...
 EQUB &EB, &ED, &EE, &EF, &F0, &F1, &F2, &F3, &F4, &F5, &F6, &F7, &F8 ; ACDF: EB ED EE... ...
 EQUB &F8, &F9, &FA, &FA, &FB, &FC, &FC, &FD, &FD, &FE, &FE, &FE, &FF ; ACEC: F8 F9 FA... ...
 EQUB &FF, &FF, &FF, &FF, &FF, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; ACF9: FF FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AD06: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AD13: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AD20: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AD2D: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AD3A: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AD47: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AD54: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AD61: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AD6E: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AD7B: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AD88: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AD95: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; ADA2: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; ADAF: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; ADBC: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; ADC9: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; ADD6: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; ADE3: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; ADF0: 00 00 FF... ...
 EQUB   0, &FF, &FF, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; ADFD: 00 FF FF... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AE0A: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AE17: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AE24: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AE31: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AE3E: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AE4B: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AE58: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AE65: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AE72: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AE7F: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AE8C: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AE99: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AEA6: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AEB3: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AEC0: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AECD: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AEDA: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AEE7: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &BF,   0,   0,   0 ; AEF4: FF FF 00... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AF01: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AF0E: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AF1B: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AF28: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AF35: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AF42: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AF4F: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AF5C: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AF69: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AF76: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AF83: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AF90: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AF9D: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AFAA: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AFB7: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; AFC4: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; AFD1: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; AFDE: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; AFEB: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   6, &12, &0C,   0 ; AFF8: 00 00 FF... ...
 EQUB   0, &A5, &94, &0A, &0A, &65, &94, &49, &FF, &38, &69, &C8, &AA ; B005: 00 A5 94... ...
 EQUB &8E,   4, &B0, &E0, &C8, &B0, &26, &A9, &D9, &9D, &72, &B0, &9D ; B012: 8E 04 B0... ...
 EQUB &5F, &B1, &9D, &58, &B2, &9D, &45, &B3, &9D, &32, &B4, &E0, &C3 ; B01F: 5F B1 9D... _..
 EQUB &B0, &11, &A9,   0, &9D, &77, &B0, &9D, &64, &B1, &9D, &5D, &B2 ; B02C: B0 11 A9... ...
 EQUB &9D, &4A, &B3, &9D, &37, &B4, &A4,   8, &B9,   0, &B0, &8D, &5C ; B039: 9D 4A B3... .J.
 EQUB &B0, &8D, &49, &B1, &8D, &42, &B2, &8D, &2F, &B3, &8D, &1C, &B4 ; B046: B0 8D 49... ..I
 EQUB &A2, &28, &AC, &E8, &7F, &EA, &EA, &18, &90, &16, &BD,   1      ; B053: A2 28 AC... .(.
 EQUS "|Ls"                                                           ; B05F: 7C 4C 73    |Ls
 EQUB &B0, &BD                                                        ; B062: B0 BD       ..
 EQUS "'|Ls"                                                          ; B064: 27 7C 4C... '|L
 EQUB &B0, &BD                                                        ; B068: B0 BD       ..
 EQUS "(|Ls"                                                          ; B06A: 28 7C 4C... (|L
 EQUB &B0, &98, &BC,   0, &7C, &9D,   0, &7C, &69,   1, &9D,   1, &7C ; B06E: B0 98 BC... ...
 EQUB &69,   1, &9D,   2, &7C, &69,   1, &9D,   3, &7C, &69,   1, &9D ; B07B: 69 01 9D... i..
 EQUB   4, &7C, &69,   1, &9D,   5, &7C, &69,   1, &9D,   6, &7C, &69 ; B088: 04 7C 69... .|i
 EQUB   1, &9D,   7, &7C, &69,   1, &9D,   8, &7C, &69,   1, &9D,   9 ; B095: 01 9D 07... ...
 EQUB &7C, &69,   1, &9D, &0A, &7C, &69,   1, &9D, &0B, &7C, &69,   1 ; B0A2: 7C 69 01... |i.
 EQUB &9D, &0C, &7C, &69,   1, &9D, &0D, &7C, &69,   1, &9D, &0E, &7C ; B0AF: 9D 0C 7C... ..|
 EQUB &69,   1, &9D, &0F, &7C, &69,   1, &9D, &10, &7C, &69,   1, &9D ; B0BC: 69 01 9D... i..
 EQUB &11, &7C, &69,   1, &9D, &12, &7C, &69,   1, &9D, &13, &7C, &69 ; B0C9: 11 7C 69... .|i
 EQUB   1, &9D, &14, &7C, &69,   1, &9D, &15, &7C, &69,   1, &9D, &16 ; B0D6: 01 9D 14... ...
 EQUB &7C, &69,   1, &9D, &17, &7C, &69,   1, &9D, &18, &7C, &69,   1 ; B0E3: 7C 69 01... |i.
 EQUB &9D, &19, &7C, &69,   1, &9D, &1A, &7C, &69,   1, &9D, &1B, &7C ; B0F0: 9D 19 7C... ..|
 EQUB &69,   1, &9D, &1C, &7C, &69,   1, &9D, &1D, &7C, &69,   1, &9D ; B0FD: 69 01 9D... i..
 EQUB &1E, &7C, &69,   1, &9D, &1F, &7C, &69,   1, &9D                ; B10A: 1E 7C 69... .|i
 EQUS " |i"                                                           ; B114: 20 7C 69     |i
 EQUB 1, &9D                                                          ; B117: 01 9D       ..
 EQUS "!|i"                                                           ; B119: 21 7C 69    !|i
 EQUB 1, &9D                                                          ; B11C: 01 9D       ..
 EQUS '"', "|i"                                                       ; B11E: 22 7C 69    "|i
 EQUB 1, &9D                                                          ; B121: 01 9D       ..
 EQUS "#|i"                                                           ; B123: 23 7C 69    #|i
 EQUB 1, &9D                                                          ; B126: 01 9D       ..
 EQUS "$|i"                                                           ; B128: 24 7C 69    $|i
 EQUB 1, &9D                                                          ; B12B: 01 9D       ..
 EQUS "%|i"                                                           ; B12D: 25 7C 69    %|i
 EQUB 1, &9D                                                          ; B130: 01 9D       ..
 EQUS "&|i"                                                           ; B132: 26 7C 69    &|i
 EQUB   1, &9D, &27, &7C, &8A, &18, &69, &28, &AA, &E0, &C8, &B0, 3   ; B135: 01 9D 27... ..'
 EQUB &4C, &5B, &B0, &A2,   0, &18, &90, &16, &BD, &C9                ; B142: 4C 5B B0... L[.
 EQUS "|L`"                                                           ; B14C: 7C 4C 60    |L`
 EQUB &B1, &BD, &EF                                                   ; B14F: B1 BD EF    ...
 EQUS "|L`"                                                           ; B152: 7C 4C 60    |L`
 EQUB &B1, &BD, &F0                                                   ; B155: B1 BD F0    ...
 EQUS "|L`"                                                           ; B158: 7C 4C 60    |L`
 EQUB &B1, &98, &BC, &C8, &7C, &9D, &C8, &7C, &69,   1, &9D, &C9, &7C ; B15B: B1 98 BC... ...
 EQUB &69,   1, &9D, &CA, &7C, &69,   1, &9D, &CB, &7C, &69,   1, &9D ; B168: 69 01 9D... i..
 EQUB &CC, &7C, &69,   1, &9D, &CD, &7C, &69,   1, &9D, &CE, &7C, &69 ; B175: CC 7C 69... .|i
 EQUB   1, &9D, &CF, &7C, &69,   1, &9D, &D0, &7C, &69,   1, &9D, &D1 ; B182: 01 9D CF... ...
 EQUB &7C, &69,   1, &9D, &D2, &7C, &69,   1, &9D, &D3, &7C, &69,   1 ; B18F: 7C 69 01... |i.
 EQUB &9D, &D4, &7C, &69,   1, &9D, &D5, &7C, &69,   1, &9D, &D6, &7C ; B19C: 9D D4 7C... ..|
 EQUB &69,   1, &9D, &D7, &7C, &69,   1, &9D, &D8, &7C, &69,   1, &9D ; B1A9: 69 01 9D... i..
 EQUB &D9, &7C, &69,   1, &9D, &DA, &7C, &69,   1, &9D, &DB, &7C, &69 ; B1B6: D9 7C 69... .|i
 EQUB   1, &9D, &DC, &7C, &69,   1, &9D, &DD, &7C, &69,   1, &9D, &DE ; B1C3: 01 9D DC... ...
 EQUB &7C, &69,   1, &9D, &DF, &7C, &69,   1, &9D, &E0, &7C, &69,   1 ; B1D0: 7C 69 01... |i.
 EQUB &9D, &E1, &7C, &69,   1, &9D, &E2, &7C, &69,   1, &9D, &E3, &7C ; B1DD: 9D E1 7C... ..|
 EQUB &69,   1, &9D, &E4, &7C, &69,   1, &9D, &E5, &7C, &69,   1, &9D ; B1EA: 69 01 9D... i..
 EQUB &E6, &7C, &69,   1, &9D, &E7, &7C, &69,   1, &9D, &E8, &7C, &69 ; B1F7: E6 7C 69... .|i
 EQUB   1, &9D, &E9, &7C, &69,   1, &9D, &EA, &7C, &69,   1, &9D, &EB ; B204: 01 9D E9... ...
 EQUB &7C, &69,   1, &9D, &EC, &7C, &69,   1, &9D, &ED, &7C, &69,   1 ; B211: 7C 69 01... |i.
 EQUB &9D, &EE, &7C, &69,   1, &9D, &EF, &7C, &8A, &18, &69, &28, &AA ; B21E: 9D EE 7C... ..|
 EQUB &E0, &C8, &B0,   3, &4C, &48, &B1, &8C,   5, &B0, &20, &48, &97 ; B22B: E0 C8 B0... ...
 EQUB &20, &96, &95, &AC,   5, &B0, &A2,   0, &18, &90, &16, &BD, &91 ; B238: 20 96 95...  ..
 EQUS "}LY"                                                           ; B245: 7D 4C 59    }LY
 EQUB &B2, &BD, &B7                                                   ; B248: B2 BD B7    ...
 EQUS "}LY"                                                           ; B24B: 7D 4C 59    }LY
 EQUB &B2, &BD, &B8                                                   ; B24E: B2 BD B8    ...
 EQUS "}LY"                                                           ; B251: 7D 4C 59    }LY
 EQUB &B2, &98, &BC, &90, &7D, &9D, &90, &7D, &69,   1, &9D, &91, &7D ; B254: B2 98 BC... ...
 EQUB &69,   1, &9D, &92, &7D, &69,   1, &9D, &93, &7D, &69,   1, &9D ; B261: 69 01 9D... i..
 EQUB &94, &7D, &69,   1, &9D, &95, &7D, &69,   1, &9D, &96, &7D, &69 ; B26E: 94 7D 69... .}i
 EQUB   1, &9D, &97, &7D, &69,   1, &9D, &98, &7D, &69,   1, &9D, &99 ; B27B: 01 9D 97... ...
 EQUB &7D, &69,   1, &9D, &9A, &7D, &69,   1, &9D, &9B, &7D, &69,   1 ; B288: 7D 69 01... }i.
 EQUB &9D, &9C, &7D, &69,   1, &9D, &9D, &7D, &69,   1, &9D, &9E, &7D ; B295: 9D 9C 7D... ..}
 EQUB &69,   1, &9D, &9F, &7D, &69,   1, &9D, &A0, &7D, &69,   1, &9D ; B2A2: 69 01 9D... i..
 EQUB &A1, &7D, &69,   1, &9D, &A2, &7D, &69,   1, &9D, &A3, &7D, &69 ; B2AF: A1 7D 69... .}i
 EQUB   1, &9D, &A4, &7D, &69,   1, &9D, &A5, &7D, &69,   1, &9D, &A6 ; B2BC: 01 9D A4... ...
 EQUB &7D, &69,   1, &9D, &A7, &7D, &69,   1, &9D, &A8, &7D, &69,   1 ; B2C9: 7D 69 01... }i.
 EQUB &9D, &A9, &7D, &69,   1, &9D, &AA, &7D, &69,   1, &9D, &AB, &7D ; B2D6: 9D A9 7D... ..}
 EQUB &69,   1, &9D, &AC, &7D, &69,   1, &9D, &AD, &7D, &69,   1, &9D ; B2E3: 69 01 9D... i..
 EQUB &AE, &7D, &69,   1, &9D, &AF, &7D, &69,   1, &9D, &B0, &7D, &69 ; B2F0: AE 7D 69... .}i
 EQUB   1, &9D, &B1, &7D, &69,   1, &9D, &B2, &7D, &69,   1, &9D, &B3 ; B2FD: 01 9D B1... ...
 EQUB &7D, &69,   1, &9D, &B4, &7D, &69,   1, &9D, &B5, &7D, &69,   1 ; B30A: 7D 69 01... }i.
 EQUB &9D, &B6, &7D, &69,   1, &9D, &B7, &7D, &8A, &18, &69, &28, &AA ; B317: 9D B6 7D... ..}
 EQUB &E0, &C8, &B0,   3, &4C, &41, &B2, &A2,   0, &18, &90, &16, &BD ; B324: E0 C8 B0... ...
 EQUS "Y~LF"                                                          ; B331: 59 7E 4C... Y~L
 EQUB &B3, &BD, &7F                                                   ; B335: B3 BD 7F    ...
 EQUS "~LF"                                                           ; B338: 7E 4C 46    ~LF
 EQUB &B3, &BD, &80                                                   ; B33B: B3 BD 80    ...
 EQUS "~LF"                                                           ; B33E: 7E 4C 46    ~LF
 EQUB &B3, &98, &BC, &58, &7E, &9D                                    ; B341: B3 98 BC... ...
 EQUS "X~i"                                                           ; B347: 58 7E 69    X~i
 EQUB 1, &9D                                                          ; B34A: 01 9D       ..
 EQUS "Y~i"                                                           ; B34C: 59 7E 69    Y~i
 EQUB 1, &9D                                                          ; B34F: 01 9D       ..
 EQUS "Z~i"                                                           ; B351: 5A 7E 69    Z~i
 EQUB 1, &9D                                                          ; B354: 01 9D       ..
 EQUS "[~i"                                                           ; B356: 5B 7E 69    [~i
 EQUB 1, &9D                                                          ; B359: 01 9D       ..
 EQUS "\~i"                                                           ; B35B: 5C 7E 69    \~i
 EQUB 1, &9D                                                          ; B35E: 01 9D       ..
 EQUS "]~i"                                                           ; B360: 5D 7E 69    ]~i
 EQUB 1, &9D                                                          ; B363: 01 9D       ..
 EQUS "^~i"                                                           ; B365: 5E 7E 69    ^~i
 EQUB 1, &9D                                                          ; B368: 01 9D       ..
 EQUS "_~i"                                                           ; B36A: 5F 7E 69    _~i
 EQUB 1, &9D                                                          ; B36D: 01 9D       ..
 EQUS "`~i"                                                           ; B36F: 60 7E 69    `~i
 EQUB 1, &9D                                                          ; B372: 01 9D       ..
 EQUS "a~i"                                                           ; B374: 61 7E 69    a~i
 EQUB 1, &9D                                                          ; B377: 01 9D       ..
 EQUS "b~i"                                                           ; B379: 62 7E 69    b~i
 EQUB 1, &9D                                                          ; B37C: 01 9D       ..
 EQUS "c~i"                                                           ; B37E: 63 7E 69    c~i
 EQUB 1, &9D                                                          ; B381: 01 9D       ..
 EQUS "d~i"                                                           ; B383: 64 7E 69    d~i
 EQUB 1, &9D                                                          ; B386: 01 9D       ..
 EQUS "e~i"                                                           ; B388: 65 7E 69    e~i
 EQUB 1, &9D                                                          ; B38B: 01 9D       ..
 EQUS "f~i"                                                           ; B38D: 66 7E 69    f~i
 EQUB 1, &9D                                                          ; B390: 01 9D       ..
 EQUS "g~i"                                                           ; B392: 67 7E 69    g~i
 EQUB 1, &9D                                                          ; B395: 01 9D       ..
 EQUS "h~i"                                                           ; B397: 68 7E 69    h~i
 EQUB 1, &9D                                                          ; B39A: 01 9D       ..
 EQUS "i~i"                                                           ; B39C: 69 7E 69    i~i
 EQUB 1, &9D                                                          ; B39F: 01 9D       ..
 EQUS "j~i"                                                           ; B3A1: 6A 7E 69    j~i
 EQUB 1, &9D                                                          ; B3A4: 01 9D       ..
 EQUS "k~i"                                                           ; B3A6: 6B 7E 69    k~i
 EQUB 1, &9D                                                          ; B3A9: 01 9D       ..
 EQUS "l~i"                                                           ; B3AB: 6C 7E 69    l~i
 EQUB 1, &9D                                                          ; B3AE: 01 9D       ..
 EQUS "m~i"                                                           ; B3B0: 6D 7E 69    m~i
 EQUB 1, &9D                                                          ; B3B3: 01 9D       ..
 EQUS "n~i"                                                           ; B3B5: 6E 7E 69    n~i
 EQUB 1, &9D                                                          ; B3B8: 01 9D       ..
 EQUS "o~i"                                                           ; B3BA: 6F 7E 69    o~i
 EQUB 1, &9D                                                          ; B3BD: 01 9D       ..
 EQUS "p~i"                                                           ; B3BF: 70 7E 69    p~i
 EQUB 1, &9D                                                          ; B3C2: 01 9D       ..
 EQUS "q~i"                                                           ; B3C4: 71 7E 69    q~i
 EQUB 1, &9D                                                          ; B3C7: 01 9D       ..
 EQUS "r~i"                                                           ; B3C9: 72 7E 69    r~i
 EQUB 1, &9D                                                          ; B3CC: 01 9D       ..
 EQUS "s~i"                                                           ; B3CE: 73 7E 69    s~i
 EQUB 1, &9D                                                          ; B3D1: 01 9D       ..
 EQUS "t~i"                                                           ; B3D3: 74 7E 69    t~i
 EQUB 1, &9D                                                          ; B3D6: 01 9D       ..
 EQUS "u~i"                                                           ; B3D8: 75 7E 69    u~i
 EQUB 1, &9D                                                          ; B3DB: 01 9D       ..
 EQUS "v~i"                                                           ; B3DD: 76 7E 69    v~i
 EQUB 1, &9D                                                          ; B3E0: 01 9D       ..
 EQUS "w~i"                                                           ; B3E2: 77 7E 69    w~i
 EQUB 1, &9D                                                          ; B3E5: 01 9D       ..
 EQUS "x~i"                                                           ; B3E7: 78 7E 69    x~i
 EQUB 1, &9D                                                          ; B3EA: 01 9D       ..
 EQUS "y~i"                                                           ; B3EC: 79 7E 69    y~i
 EQUB 1, &9D                                                          ; B3EF: 01 9D       ..
 EQUS "z~i"                                                           ; B3F1: 7A 7E 69    z~i
 EQUB 1, &9D                                                          ; B3F4: 01 9D       ..
 EQUS "{~i"                                                           ; B3F6: 7B 7E 69    {~i
 EQUB 1, &9D                                                          ; B3F9: 01 9D       ..
 EQUS "|~i"                                                           ; B3FB: 7C 7E 69    |~i
 EQUB 1, &9D                                                          ; B3FE: 01 9D       ..
 EQUS "}~i"                                                           ; B400: 7D 7E 69    }~i
 EQUB 1, &9D                                                          ; B403: 01 9D       ..
 EQUS "~~i"                                                           ; B405: 7E 7E 69    ~~i
 EQUB   1, &9D, &7F, &7E, &8A, &18, &69, &28, &AA, &E0, &C8, &B0,   3 ; B408: 01 9D 7F... ...
 EQUB &4C, &2E, &B3, &A2,   0, &18, &90, &16, &BD, &21, &7F, &4C, &33 ; B415: 4C 2E B3... L..
 EQUB &B4, &BD, &47, &7F, &4C, &33, &B4, &BD, &48, &7F, &4C, &33, &B4 ; B422: B4 BD 47... ..G
 EQUB &98, &BC, &20, &7F, &9D, &20, &7F, &69,   1, &9D, &21, &7F, &69 ; B42F: 98 BC 20... ..
 EQUB   1, &9D, &22, &7F, &69,   1, &9D, &23, &7F, &69,   1, &9D, &24 ; B43C: 01 9D 22... .."
 EQUB &7F, &69,   1, &9D, &25, &7F, &69,   1, &9D, &26, &7F, &69,   1 ; B449: 7F 69 01... .i.
 EQUB &9D, &27, &7F, &69,   1, &9D, &28, &7F, &69,   1, &9D, &29, &7F ; B456: 9D 27 7F... .'.
 EQUB &69,   1, &9D, &2A, &7F, &69,   1, &9D, &2B, &7F, &69,   1, &9D ; B463: 69 01 9D... i..
 EQUB &2C, &7F, &69,   1, &9D, &2D, &7F, &69,   1, &9D, &2E, &7F, &69 ; B470: 2C 7F 69... ,.i
 EQUB   1, &9D, &2F, &7F, &69,   1, &9D, &30, &7F, &69,   1, &9D, &31 ; B47D: 01 9D 2F... ../
 EQUB &7F, &69,   1, &9D, &32, &7F, &69,   1, &9D, &33, &7F, &69,   1 ; B48A: 7F 69 01... .i.
 EQUB &9D, &34, &7F, &69,   1, &9D, &35, &7F, &69,   1, &9D, &36, &7F ; B497: 9D 34 7F... .4.
 EQUB &69,   1, &9D, &37, &7F, &69,   1, &9D, &38, &7F, &69,   1, &9D ; B4A4: 69 01 9D... i..
 EQUB &39, &7F, &69,   1, &9D, &3A, &7F, &69,   1, &9D, &3B, &7F, &69 ; B4B1: 39 7F 69... 9.i
 EQUB   1, &9D, &3C, &7F, &69,   1, &9D, &3D, &7F, &69,   1, &9D, &3E ; B4BE: 01 9D 3C... ..<
 EQUB &7F, &69,   1, &9D, &3F, &7F, &69,   1, &9D, &40, &7F, &69,   1 ; B4CB: 7F 69 01... .i.
 EQUB &9D, &41, &7F, &69,   1, &9D, &42, &7F, &69,   1, &9D, &43, &7F ; B4D8: 9D 41 7F... .A.
 EQUB &69,   1, &9D, &44, &7F, &69,   1, &9D, &45, &7F, &69,   1, &9D ; B4E5: 69 01 9D... i..
 EQUB &46, &7F, &69,   1, &9D, &47, &7F, &8A, &18, &69, &28, &AA, &E0 ; B4F2: 46 7F 69... F.i
 EQUB &C8, &B0,   3, &4C, &1B, &B4, &A9,   1, &AE,   4, &B0, &E0, &C8 ; B4FF: C8 B0 03... ...
 EQUB &B0, &22, &9D, &72, &B0, &9D, &5F, &B1, &9D, &58, &B2, &9D, &45 ; B50C: B0 22 9D... .".
 EQUB &B3, &9D, &32, &B4, &E0, &C3, &B0, &0F, &9D, &77, &B0, &9D, &64 ; B519: B3 9D 32... ..2
 EQUB &B1, &9D, &5D, &B2, &9D, &4A, &B3, &9D, &37, &B4, &A6, &95, &BD ; B526: B1 9D 5D... ..]
 EQUB &60, &3A, &18, &65, &94, &8D, &E8, &7F, &60,   0,   0, &FF, &FF ; B533: 60 3A 18... `:.
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; B540: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; B54D: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; B55A: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; B567: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; B574: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; B581: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; B58E: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; B59B: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; B5A8: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; B5B5: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF ; B5C2: FF FF 00... ...
 EQUB &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF ; B5CF: FF 00 00... ...
 EQUB   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0 ; B5DC: 00 00 FF... ...
 EQUB   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0, &FF, &FF,   0,   0 ; B5E9: 00 FF FF... ...
 EQUB &FF, &FF,   0,   0, &FF, &FF,   0, &40, &FF, &FF                ; B5F6: FF FF 00... ...

 ORG &BFFE

 EQUB 0, &C0                                                          ; BFFE: 00 C0       ..

.Entry1
 JMP CC00E                                                            ; C000: 4C 0E C0    L..

.LC003
 EQUB 0                                                               ; C003: 00          .
.LC004
 EQUB 0, &11, 4, &11, 1, &11, 2, &13, 0, &FF                          ; C004: 00 11 04... ...

.CC00E
 LDA #0                                                               ; C00E: A9 00       ..
 JSR LFF90                                                            ; C010: 20 90 FF     ..
 LDA #&FF                                                             ; C013: A9 FF       ..
 STA L0329                                                            ; C015: 8D 29 03    .).
 JSR CC330                                                            ; C018: 20 30 C3     0.
 JSR sub_CC2CF                                                        ; C01B: 20 CF C2     ..
 JSR sub_CC2EF                                                        ; C01E: 20 EF C2     ..
 LDA #2                                                               ; C021: A9 02       ..
 JSR sub_CC057                                                        ; C023: 20 57 C0     W.
 LDA #&7B ; '{'                                                       ; C026: A9 7B       .{
 NOP                                                                  ; C028: EA          .
 PHA                                                                  ; C029: 48          H
 LDA #3                                                               ; C02A: A9 03       ..
 JSR sub_CC057                                                        ; C02C: 20 57 C0     W.
 LDA #4                                                               ; C02F: A9 04       ..
 JSR sub_CC057                                                        ; C031: 20 57 C0     W.
 PLA                                                                  ; C034: 68          h
 TAX                                                                  ; C035: AA          .
 JSR sub_CC0A4                                                        ; C036: 20 A4 C0     ..
 LDX #&30 ; '0'                                                       ; C039: A2 30       .0
 LDY #&FD                                                             ; C03B: A0 FD       ..
 CLC                                                                  ; C03D: 18          .
 STX L00C3                                                            ; C03E: 86 C3       ..
 STY L00C4                                                            ; C040: 84 C4       ..
 LDY #&1F                                                             ; C042: A0 1F       ..
.loop_CC044
 LDA L0314,Y                                                          ; C044: B9 14 03    ...
 BCS CC04B                                                            ; C047: B0 02       ..
 LDA (L00C3),Y                                                        ; C049: B1 C3       ..
.CC04B
 STA L0314,Y                                                          ; C04B: 99 14 03    ...
 DEY                                                                  ; C04E: 88          .
 BPL loop_CC044                                                       ; C04F: 10 F3       ..
 JSR osnewl                                                           ; C051: 20 E7 FF     ..            ; Write newline (characters 10 and 13)
 JMP CC0CB                                                            ; C054: 4C CB C0    L..

.sub_CC057
 JSR sub_CC069                                                        ; C057: 20 69 C0     i.
 LDA #1                                                               ; C05A: A9 01       ..
 LDX #8                                                               ; C05C: A2 08       ..
 LDY #1                                                               ; C05E: A0 01       ..
 JSR LFFBA                                                            ; C060: 20 BA FF     ..
 LDA #0                                                               ; C063: A9 00       ..
 JSR LFFD5                                                            ; C065: 20 D5 FF     ..
 RTS                                                                  ; C068: 60          `

.sub_CC069
 TAX                                                                  ; C069: AA          .
 CMP #&0A                                                             ; C06A: C9 0A       ..
 BCC CC070                                                            ; C06C: 90 02       ..
 ADC #&37 ; '7'                                                       ; C06E: 69 37       i7
.CC070
 CLC                                                                  ; C070: 18          .
 ADC #&30 ; '0'                                                       ; C071: 69 30       i0
 STA LC092                                                            ; C073: 8D 92 C0    ...
 TXA                                                                  ; C076: 8A          .
 ASL A                                                                ; C077: 0A          .
 TAX                                                                  ; C078: AA          .
 LDA LC003,X                                                          ; C079: BD 03 C0    ...
 STA LC194                                                            ; C07C: 8D 94 C1    ...
 LDA LC004,X                                                          ; C07F: BD 04 C0    ...
 STA LC198                                                            ; C082: 8D 98 C1    ...
 LDX #&8F                                                             ; C085: A2 8F       ..
 LDY #&C0                                                             ; C087: A0 C0       ..
 LDA #4                                                               ; C089: A9 04       ..
 JSR LFFBD                                                            ; C08B: 20 BD FF     ..
 RTS                                                                  ; C08E: 60          `

 EQUS "GMA"                                                           ; C08F: 47 4D 41    GMA
.LC092
 EQUS "  WAS HERE 1986 OK"                                            ; C092: 20 20 57...   W

.sub_CC0A4
 LDA L0001                                                            ; C0A4: A5 01       ..
 PHA                                                                  ; C0A6: 48          H
 AND #&FE                                                             ; C0A7: 29 FE       ).
 STA L0001                                                            ; C0A9: 85 01       ..
.CC0AB
 TXA                                                                  ; C0AB: 8A          .
.sub_CC0AC
LC0AD = sub_CC0AC+1
LC0AE = sub_CC0AC+2
 EOR Entry3                                                           ; C0AC: 4D 00 0D    M..
.sub_CC0AF
LC0B0 = sub_CC0AF+1
LC0B1 = sub_CC0AF+2
 STA Entry3                                                           ; C0AF: 8D 00 0D    ...
 INC LC0AD                                                            ; C0B2: EE AD C0    ...
 INC LC0B0                                                            ; C0B5: EE B0 C0    ...
 BNE CC0AB                                                            ; C0B8: D0 F1       ..
 INC LC0AE                                                            ; C0BA: EE AE C0    ...
 INC LC0B1                                                            ; C0BD: EE B1 C0    ...
 LDA LC0AE                                                            ; C0C0: AD AE C0    ...
 CMP #&40 ; '@'                                                       ; C0C3: C9 40       .@
 BNE CC0AB                                                            ; C0C5: D0 E4       ..
 PLA                                                                  ; C0C7: 68          h
 STA L0001                                                            ; C0C8: 85 01       ..
 RTS                                                                  ; C0CA: 60          `

.CC0CB
 LDA #4                                                               ; C0CB: A9 04       ..
 STA L0288                                                            ; C0CD: 8D 88 02    ...
 JMP L3F00                                                            ; C0D0: 4C 00 3F    L.?

.sub_CC0D3
 JSR sub_CC2EF                                                        ; C0D3: 20 EF C2     ..
 JSR sub_CC2C5                                                        ; C0D6: 20 C5 C2     ..
 RTS                                                                  ; C0D9: 60          `

 EQUB &A9,   6, &85, &31, &20, &0A, &F5, &50, &FE, &B8, &AD,   1, &1C ; C0DA: A9 06 85... ...
 EQUB &99,   0,   6, &C8, &D0, &F4, &A0, &BA, &50, &FE, &B8, &AD,   1 ; C0E7: 99 00 06... ...
 EQUB &1C, &99,   0,   1, &C8, &D0, &F4, &20, &E0, &F8, &A5, &38, &C5 ; C0F4: 1C 99 00... ...
 EQUB &47, &F0,   4, &A9,   4, &D0, &3F, &20, &E9, &F5, &C5, &3A, &F0 ; C101: 47 F0 04... G..
 EQUB   4, &A9,   5, &D0, &34, &AD,   1,   6, &85,   7, &A0,   2, &A2 ; C10E: 04 A9 05... ...
 EQUB &FF, &AD,   0,   6, &F0,   3, &8E,   1,   6, &EE,   1,   6, &BE ; C11B: FF AD 00... ...
 EQUB   0,   6, &E0,   1, &D0,   3, &20, &82,   3, &20, &82,   3, &C8 ; C128: 00 06 E0... ...
 EQUB &CC,   1,   6, &D0, &ED, &AD,   0,   6, &F0, &0E, &C5,   6, &85 ; C135: CC 01 06... ...
 EQUB   6, &F0,   5, &A9,   1, &4C, &69, &F9, &4C,   4,   3, &A2,   1 ; C142: 06 F0 05... ...
 EQUB &20, &82,   3, &A2,   2, &20, &82,   3, &A9, &7F, &4C, &69, &F9 ; C14F: 20 82 03...  ..
 EQUB &2C,   0, &18, &10, &FB, &A9, &10, &8D,   0, &18, &2C,   0, &18 ; C15C: 2C 00 18... ,..
 EQUB &30, &FB, &8A                                                   ; C169: 30 FB 8A    0..
 EQUS "JJJJ"                                                          ; C16C: 4A 4A 4A... JJJ
 EQUB &8D,   0, &18, &0A, &29, &0F, &EA, &8D,   0, &18, &8A, &29, &0F ; C170: 8D 00 18... ...
 EQUB &EA, &8D,   0, &18, &0A, &29, &0F, &EA, &8D,   0, &18, &A9, &0F ; C17D: EA 8D 00... ...
 EQUB &EA, &EA, &8D,   0, &18                                         ; C18A: EA EA 8D... ...
 EQUS "` B"                                                           ; C18F: 60 20 42    ` B
 EQUB &D0, &A9                                                        ; C192: D0 A9       ..
.LC194
 EQUB &FF, &85, 6, &A9                                                ; C194: FF 85 06... ...
.LC198
 EQUB &FF, &85,   7, &A9, &E0, &85,   0, &A5,   0, &30, &FC, &C9, &7F ; C198: FF 85 07... ...
 EQUB &F0,   2, &90, &F2, &4C, &48, &D0, &A9, &0F, &8D,   0, &DD, &AD ; C1A5: F0 02 90... ...
 EQUB   0, &DD, &10, &FB, &AD, &12, &D0, &C9, &31, &90,   6, &29,   6 ; C1B2: 00 DD 10... ...
 EQUB &C9,   2, &F0, &F3, &A9,   7, &8D,   0, &DD, &EA, &EA, &EA, &EA ; C1BF: C9 02 F0... ...
 EQUB &EA, &EA, &EA, &EA, &EA, &EA, &EA, &AE,   0, &DD, &BD,   0,   1 ; C1CC: EA EA EA... ...
 EQUB &EA, &AE,   0, &DD, &1D,   8,   1, &EA, &AE,   0, &DD, &1D, &10 ; C1D9: EA AE 00... ...
 EQUB   1, &EA, &AE,   0, &DD, &1D, &18,   1, &60, &A9,   0, &85, &43 ; C1E6: 01 EA AE... ...
 EQUB &20, &8D, &C2, &A9, &57, &20, &DD, &ED, &A5, &43, &20, &DD, &ED ; C1F3: 20 8D C2...  ..
 EQUB &A9,   3, &20, &DD, &ED, &A9, &20, &20, &DD, &ED, &A4, &43, &18 ; C200: A9 03 20... ..
 EQUB &A5                                                             ; C20D: A5          .
 EQUS "Ci "                                                           ; C20E: 43 69 20    Ci
 EQUB &85, &43, &B9, &DA, &C0, &20, &DD, &ED, &C8, &C4, &43, &D0, &F5 ; C211: 85 43 B9... .C.
 EQUB &20, &CC, &FF, &A5, &43, &C9, &D2, &90, &CC, &20, &8D, &C2, &A9 ; C21E: 20 CC FF...  ..
 EQUB &45, &20, &DD, &ED, &A9, &B6, &20, &DD, &ED, &A9,   3, &20, &DD ; C22B: 45 20 DD... E .
 EQUB &ED, &20, &CC, &FF, &AD,   0, &DD, &29,   7, &85, &44,   9,   8 ; C238: ED 20 CC... . .
 EQUB &85, &43, &78, &A5,   1, &48, &29, &FD, &85,   1, &20, &AD, &C2 ; C245: 85 43 78... .Cx
 EQUB &A0,   0, &20, &0A, &C3, &20, &AC, &C1, &C9,   1, &D0,   7, &20 ; C252: A0 00 20... ..
 EQUB &AC, &C1, &C9,   1, &D0,   9, &91, &AE, &C8, &D0, &EA, &E6, &AF ; C25F: AC C1 C9... ...
 EQUB &D0, &E6, &A5, &44, &8D, &2F, &C3, &68, &85,   1, &20, &46, &F6 ; C26C: D0 E6 A5... ...
 EQUB &AD, &11, &D0, &10, &FB, &20, &A3, &FD, &AD,   0, &DD, &29, &FF ; C279: AD 11 D0... ...
 EQUB &0D, &2F, &C3, &8D,   0, &DD, &60, &A9,   0, &20, &BD, &FF, &A9 ; C286: 0D 2F C3... ./.
 EQUB &0F, &A8, &A2,   8, &20, &BA, &FF, &20, &C0, &FF, &A2, &0F, &20 ; C293: 0F A8 A2... ...
 EQUB &C9, &FF, &A9, &4D, &20, &D2, &FF, &A9, &2D, &20, &D2, &FF, &60 ; C2A0: C9 FF A9... ...
 EQUB &20, &AC, &C1, &85, &AE, &8D, &2C,   3, &C9,   1, &D0,   3, &20 ; C2AD: 20 AC C1...  ..
 EQUB &AC, &C1, &20, &AC, &C1, &85, &AF, &8D, &2D,   3, &60           ; C2BA: AC C1 20... ..

.sub_CC2C5
 LDA #&EF                                                             ; C2C5: A9 EF       ..
 STA L0330                                                            ; C2C7: 8D 30 03    .0.
 LDA #&C1                                                             ; C2CA: A9 C1       ..
 STA L0331                                                            ; C2CC: 8D 31 03    .1.
.sub_CC2CF
 LDA #&DA                                                             ; C2CF: A9 DA       ..
 STA L032A                                                            ; C2D1: 8D 2A 03    .*.
 LDA #&C2                                                             ; C2D4: A9 C2       ..
 STA L032B                                                            ; C2D6: 8D 2B 03    .+.
 RTS                                                                  ; C2D9: 60          `

 EQUB   8, &78, &A5, 1, &48, &29, &FD, 9, 5, &85, 1, &20, &AC, &C1    ; C2DA: 08 78 A5... .x.
 EQUB &A8, &68, &85, 1, &98, &28, &60                                 ; C2E8: A8 68 85... .h.

.sub_CC2EF
 LDX #0                                                               ; C2EF: A2 00       ..
 LDY #0                                                               ; C2F1: A0 00       ..
.loop_CC2F3
 LDA #8                                                               ; C2F3: A9 08       ..
 STA LC32F                                                            ; C2F5: 8D 2F C3    ./.
 LDA LC313,X                                                          ; C2F8: BD 13 C3    ...
.loop_CC2FB
 STA L0100,Y                                                          ; C2FB: 99 00 01    ...
 INY                                                                  ; C2FE: C8          .
 DEC LC32F                                                            ; C2FF: CE 2F C3    ./.
 BNE loop_CC2FB                                                       ; C302: D0 F7       ..
 INX                                                                  ; C304: E8          .
 CPX #&1C                                                             ; C305: E0 1C       ..
 BCC loop_CC2F3                                                       ; C307: 90 EA       ..
 RTS                                                                  ; C309: 60          `

 EQUB &AD, &12, &D0, &29, 8, &8D, &20, &D0, &60                       ; C30A: AD 12 D0... ...
.LC313
 EQUB &A0, &50, &0A,   5, 0, 0,   0,   0, &20, &10, 2, 1, &FF, &FF    ; C313: A0 50 0A... .P.
 EQUB &FF, &FF, &80, &40, 8, 4, &FF, &FF, &FF, &FF, 0, 0,   0,   0    ; C321: FF FF 80... ...
.LC32F
 EQUB &FF                                                             ; C32F: FF          .

.CC330
 LDA LD011                                                            ; C330: AD 11 D0    ...
 BPL CC330                                                            ; C333: 10 FB       ..
 LDA #2                                                               ; C335: A9 02       ..
 STA LD020                                                            ; C337: 8D 20 D0    . .
 STA LD021                                                            ; C33A: 8D 21 D0    .!.
 LDA LC373                                                            ; C33D: AD 73 C3    .s.
 BNE CC35E                                                            ; C340: D0 1C       ..
 INC LC373                                                            ; C342: EE 73 C3    .s.
 LDA #&74 ; 't'                                                       ; C345: A9 74       .t
 STA L0003                                                            ; C347: 85 03       ..
 LDA #&C3                                                             ; C349: A9 C3       ..
 STA L0004                                                            ; C34B: 85 04       ..
 JSR sub_CC366                                                        ; C34D: 20 66 C3     f.
.loop_CC350
 JSR LFFE4                                                            ; C350: 20 E4 FF     ..
 CMP #&4E ; 'N'                                                       ; C353: C9 4E       .N
 BEQ CC35E                                                            ; C355: F0 07       ..
 CMP #&59 ; 'Y'                                                       ; C357: C9 59       .Y
 BNE loop_CC350                                                       ; C359: D0 F5       ..
 JSR sub_CC0D3                                                        ; C35B: 20 D3 C0     ..
.CC35E
 LDA #&23 ; '#'                                                       ; C35E: A9 23       .#
 STA L0003                                                            ; C360: 85 03       ..
 LDA #&C4                                                             ; C362: A9 C4       ..
 STA L0004                                                            ; C364: 85 04       ..
.sub_CC366
 LDY #0                                                               ; C366: A0 00       ..
.loop_CC368
 LDA (L0003),Y                                                        ; C368: B1 03       ..
 BEQ return_1                                                         ; C36A: F0 06       ..
 JSR LFFD2                                                            ; C36C: 20 D2 FF     ..
 INY                                                                  ; C36F: C8          .
 BNE loop_CC368                                                       ; C370: D0 F6       ..
.return_1
 RTS                                                                  ; C372: 60          `

.LC373
 EQUB 0, &93, &96, &8E, 8                                             ; C373: 00 93 96... ...
 EQUS "PBJ                                GMA86"                      ; C378: 50 42 4A... PBJ
 EQUB &11, &11, &11, &11, &11, &11, &11, &11, &11, &9E                ; C3A0: 11 11 11... ...
 EQUS " DO YOU WANT TO USE"                                           ; C3AA: 20 44 4F...  DO
 EQUB &0D, &0D                                                        ; C3BD: 0D 0D       ..
 EQUS " THE FAST LOADER? (Y/N)"                                       ; C3BF: 20 54 48...  TH
 EQUB &0D, &0D, &0D, &0D                                              ; C3D6: 0D 0D 0D... ...
 EQUS " THE FAST LOAD OPTION WILL"                                    ; C3DA: 20 54 48...  TH
 EQUB &0D                                                             ; C3F4: 0D          .
 EQUS " ONLY WORK ON PERFECTLY"                                       ; C3F5: 20 4F 4E...  ON
 EQUB &0D                                                             ; C40C: 0D          .
 EQUS " ALIGNED DISK DRIVES."                                         ; C40D: 20 41 4C...  AL
 EQUB 0, &93, &96, &8E, 8                                             ; C422: 00 93 96... ...
 EQUS "PBJ                                GMA87"                      ; C427: 50 42 4A... PBJ
 EQUB &11, &11, &11, &11, &11, &11, &11, &11, &11, &9E                ; C44F: 11 11 11... ...
 EQUS "              LOADING"                                         ; C459: 20 20 20...
 EQUB &0D, &0D                                                        ; C46E: 0D 0D       ..
 EQUS "              SENTRY.  "                                       ; C470: 20 20 20...
 EQUB &0D, &0D, 0                                                     ; C487: 0D 0D 00    ...

 ORG &C7FE

 EQUB 0, &C8                                                          ; C7FE: 00 C8       ..

.Entry2
 LDA #0                                                               ; C800: A9 00       ..
 STA L00FB                                                            ; C802: 85 FB       ..
 LDA #3                                                               ; C804: A9 03       ..
 STA L00FC                                                            ; C806: 85 FC       ..
 LDA #&8C                                                             ; C808: A9 8C       ..
 STA L00FD                                                            ; C80A: 85 FD       ..
 LDA #&C8                                                             ; C80C: A9 C8       ..
 STA L00FE                                                            ; C80E: 85 FE       ..
.CC810
 JSR sub_CC86C                                                        ; C810: 20 6C C8     l.
 LDA #&57 ; 'W'                                                       ; C813: A9 57       .W
 JSR LFFD2                                                            ; C815: 20 D2 FF     ..
 LDA L00FB                                                            ; C818: A5 FB       ..
 JSR LFFD2                                                            ; C81A: 20 D2 FF     ..
 LDA L00FC                                                            ; C81D: A5 FC       ..
 JSR LFFD2                                                            ; C81F: 20 D2 FF     ..
 LDA #&20 ; ' '                                                       ; C822: A9 20       .
 JSR LFFD2                                                            ; C824: 20 D2 FF     ..
 LDX #&20 ; ' '                                                       ; C827: A2 20       .
 LDY #0                                                               ; C829: A0 00       ..
 CLC                                                                  ; C82B: 18          .
 LDA L00FB                                                            ; C82C: A5 FB       ..
 ADC #&20 ; ' '                                                       ; C82E: 69 20       i
 STA L00FB                                                            ; C830: 85 FB       ..
 LDA #0                                                               ; C832: A9 00       ..
 ADC L00FC                                                            ; C834: 65 FC       e.
 STA L00FC                                                            ; C836: 85 FC       ..
.loop_CC838
 LDA (L00FD),Y                                                        ; C838: B1 FD       ..
 JSR LFFD2                                                            ; C83A: 20 D2 FF     ..
 INC L00FD                                                            ; C83D: E6 FD       ..
 BNE CC843                                                            ; C83F: D0 02       ..
 INC L00FE                                                            ; C841: E6 FE       ..
.CC843
 DEX                                                                  ; C843: CA          .
 BNE loop_CC838                                                       ; C844: D0 F2       ..
 JSR LFFCC                                                            ; C846: 20 CC FF     ..
 LDA L00FB                                                            ; C849: A5 FB       ..
 CMP #&B5                                                             ; C84B: C9 B5       ..
 LDA L00FC                                                            ; C84D: A5 FC       ..
 SBC #3                                                               ; C84F: E9 03       ..
 BCC CC810                                                            ; C851: 90 BD       ..
 JSR sub_CC86C                                                        ; C853: 20 6C C8     l.
 LDA #&45 ; 'E'                                                       ; C856: A9 45       .E
 JSR LFFD2                                                            ; C858: 20 D2 FF     ..
 LDA #&97                                                             ; C85B: A9 97       ..
 JSR LFFD2                                                            ; C85D: 20 D2 FF     ..
 LDA #3                                                               ; C860: A9 03       ..
 JSR LFFD2                                                            ; C862: 20 D2 FF     ..
 JSR LFFCC                                                            ; C865: 20 CC FF     ..
 JSR LFFE4                                                            ; C868: 20 E4 FF     ..
 RTS                                                                  ; C86B: 60          `

.sub_CC86C
 LDA #0                                                               ; C86C: A9 00       ..
 JSR LFFBD                                                            ; C86E: 20 BD FF     ..
 LDA #&0F                                                             ; C871: A9 0F       ..
 TAY                                                                  ; C873: A8          .              ; Y=&0F
 LDX #8                                                               ; C874: A2 08       ..
 JSR LFFBA                                                            ; C876: 20 BA FF     ..
 JSR LFFC0                                                            ; C879: 20 C0 FF     ..
 LDX #&0F                                                             ; C87C: A2 0F       ..
 JSR LFFC9                                                            ; C87E: 20 C9 FF     ..
 LDA #&4D ; 'M'                                                       ; C881: A9 4D       .M
 JSR LFFD2                                                            ; C883: 20 D2 FF     ..
 LDA #&2D ; '-'                                                       ; C886: A9 2D       .-
 JSR LFFD2                                                            ; C888: 20 D2 FF     ..
 RTS                                                                  ; C88B: 60          `

 EQUB &AD,   0, &1C, &29, &9F, &8D,   0, &1C, &A0, &5A, &88, &D0,   5 ; C88C: AD 00 1C... ...
 EQUB &A9,   2, &4C, &69, &F9, &2C,   0, &1C, &30, &FB, &AD,   1, &1C ; C899: A9 02 4C... ..L
 EQUB &B8, &A2,   4, &50, &FE, &B8, &AD,   1, &1C, &9D,   0,   5, &CA ; C8A6: B8 A2 04... ...
 EQUB &10, &F4, &C9, &A9, &D0, &DD, &AD,   4,   5, &C9, &69, &D0, &D6 ; C8B3: 10 F4 C9... ...
 EQUB &A0,   0, &2C,   0, &1C, &30, &FB, &A2,   0, &E8, &2C,   0, &1C ; C8C0: A0 00 2C... ..,
 EQUB &10, &FA, &8A, &99,   0,   5, &C8, &C0, &0A, &D0, &EA, &A2,   2 ; C8CD: 10 FA 8A... ...
 EQUB &BD,   0,   5, &CD,   1,   5, &2E, &0A,   5, &E8, &E0, &0A, &D0 ; C8DA: BD 00 05... ...
 EQUB &F2, &AE, &0A,   5, &2C,   0, &18, &10, &FB, &A9, &10, &8D,   0 ; C8E7: F2 AE 0A... ...
 EQUB &18, &2C,   0, &18, &30, &FB, &8A                               ; C8F4: 18 2C 00... .,.
 EQUS "JJJJ"                                                          ; C8FB: 4A 4A 4A... JJJ
 EQUB &8D,   0, &18, &0A, &29, &0F, &EA, &8D,   0, &18, &8A, &29, &0F ; C8FF: 8D 00 18... ...
 EQUB &EA, &8D,   0, &18, &0A, &29, &0F, &EA, &8D,   0, &18, &A9, &0F ; C90C: EA 8D 00... ...
 EQUB &EA, &EA, &8D,   0, &18, &A9,   1, &4C, &69, &F9, &A9, &26, &85 ; C919: EA EA 8D... ...
 EQUB   6, &A9,   1, &85,   7, &20, &18, &C1, &A9, &E0, &85,   0, &A5 ; C926: 06 A9 01... ...
 EQUB   0, &30, &FC, &C9,   2, &90,   6, &4C, &AE,   3, &20, &2C, &C1 ; C933: 00 30 FC... .0.
 EQUB &60                                                             ; C940: 60          `
.pydis_end


SAVE "null.bin", pydis_start, pydis_end
