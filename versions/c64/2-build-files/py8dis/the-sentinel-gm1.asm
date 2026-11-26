; Memory locations
L0000       = &0000
L0001       = &0001
L0003       = &0003
L0004       = &0004
L0006       = &0006
L0007       = &0007
L0031       = &0031
L0038       = &0038
L003A       = &003A
L0043       = &0043
L0044       = &0044
L0047       = &0047
L00AE       = &00AE
L00AF       = &00AF
L00C3       = &00C3
L00C4       = &00C4
L0100       = &0100
L0108       = &0108
L0110       = &0110
L0118       = &0118
L0288       = &0288
L0304       = &0304
L0314       = &0314
L0329       = &0329
L032A       = &032A
L032B       = &032B
L032C       = &032C
L032D       = &032D
L0330       = &0330
L0331       = &0331
L0382       = &0382
L0600       = &0600
L0601       = &0601
L0D00       = &0D00
L1800       = &1800
L1C01       = &1C01
L3F00       = &3F00
LD011       = &D011
LD012       = &D012
LD020       = &D020
LD021       = &D021
LD042       = &D042
LD048       = &D048
LDD00       = &DD00
LEDDD       = &EDDD
LF50A       = &F50A
LF5E9       = &F5E9
LF646       = &F646
LF8E0       = &F8E0
LF969       = &F969
LFDA3       = &FDA3
KERNALSCINIT = &FF81
KERNALRESTOR = &FF8A
KERNALSETMSG = &FF90
KERNALSETLFS = &FFBA
KERNALSETNAM = &FFBD
LFFC0       = &FFC0
LFFC9       = &FFC9
LFFCC       = &FFCC
KERNALCHROUT = &FFD2
KERNALLOAD  = &FFD5
KERNALGETIN = &FFE4
KERNALCLALL = &FFE7

 ORG &BFFE

.pydis_start
 EQUB 0, &C0                  ; BFFE: 00 C0       ..

.Entry
 JMP load1                    ; C000: 4C 0E C0    L..

.trackSector
 EQUB 0                       ; C003: 00          .
.LC004
 EQUB 0, &11, 4, &11, 1, &11  ; C004: 00 11 04... ...
 EQUB 2, &13, 0, &FF          ; C00A: 02 13 00... ...

.load1
 LDA #0                       ; C00E: A9 00       ..
 JSR KERNALSETMSG             ; C010: 20 90 FF     ..
 LDA #&FF                     ; C013: A9 FF       ..
 STA L0329                    ; C015: 8D 29 03    .).
 JSR OfferFastLoader          ; C018: 20 30 C3     0.
 JSR fast46a                  ; C01B: 20 CF C2     ..
 JSR fast47                   ; C01E: 20 EF C2     ..
 LDA #2                       ; C021: A9 02       ..
 JSR LoadGMAFile              ; C023: 20 57 C0     W.
 LDA #&7B ; '{'               ; C026: A9 7B       .{
 NOP                          ; C028: EA          .
 PHA                          ; C029: 48          H
 LDA #3                       ; C02A: A9 03       ..
 JSR LoadGMAFile              ; C02C: 20 57 C0     W.
 LDA #4                       ; C02F: A9 04       ..
 JSR LoadGMAFile              ; C031: 20 57 C0     W.
 PLA                          ; C034: 68          h
 TAX                          ; C035: AA          .
 JSR SetUpFastLoader          ; C036: 20 A4 C0     ..
 LDX #&30 ; '0'               ; C039: A2 30       .0
 LDY #&FD                     ; C03B: A0 FD       ..
 CLC                          ; C03D: 18          .
 STX L00C3                    ; C03E: 86 C3       ..
 STY L00C4                    ; C040: 84 C4       ..
 LDY #&1F                     ; C042: A0 1F       ..
.loop_CC044
 LDA L0314,Y                  ; C044: B9 14 03    ...
 BCS CC04B                    ; C047: B0 02       ..
 LDA (L00C3),Y                ; C049: B1 C3       ..
.CC04B
 STA L0314,Y                  ; C04B: 99 14 03    ...
 DEY                          ; C04E: 88          .
 BPL loop_CC044               ; C04F: 10 F3       ..
 JSR KERNALCLALL              ; C051: 20 E7 FF     ..            ; Write newline (characters 10 and 13)
 JMP CC0CB                    ; C054: 4C CB C0    L..

.LoadGMAFile
 JSR SetUpGMAFile             ; C057: 20 69 C0     i.
 LDA #1                       ; C05A: A9 01       ..
 LDX #8                       ; C05C: A2 08       ..
 LDY #1                       ; C05E: A0 01       ..
 JSR KERNALSETLFS             ; C060: 20 BA FF     ..
 LDA #0                       ; C063: A9 00       ..
 JSR KERNALLOAD               ; C065: 20 D5 FF     ..
 RTS                          ; C068: 60          `

.SetUpGMAFile
 TAX                          ; C069: AA          .
 CMP #&0A                     ; C06A: C9 0A       ..
 BCC CC070                    ; C06C: 90 02       ..
 ADC #&37 ; '7'               ; C06E: 69 37       i7
.CC070
 CLC                          ; C070: 18          .
 ADC #&30 ; '0'               ; C071: 69 30       i0
 STA fileNumber               ; C073: 8D 92 C0    ...
 TXA                          ; C076: 8A          .
 ASL A                        ; C077: 0A          .
 TAX                          ; C078: AA          .
 LDA trackSector,X            ; C079: BD 03 C0    ...
 STA LC194                    ; C07C: 8D 94 C1    ...
 LDA LC004,X                  ; C07F: BD 04 C0    ...
 STA LC198                    ; C082: 8D 98 C1    ...
 LDX #&8F                     ; C085: A2 8F       ..
 LDY #&C0                     ; C087: A0 C0       ..
 LDA #4                       ; C089: A9 04       ..
 JSR KERNALSETNAM             ; C08B: 20 BD FF     ..
 RTS                          ; C08E: 60          `

 EQUS "GMA"                   ; C08F: 47 4D 41    GMA
.fileNumber
 EQUS "  WAS HERE 1986 OK"    ; C092: 20 20 57...   W

.SetUpFastLoader
 LDA L0001                    ; C0A4: A5 01       ..
 PHA                          ; C0A6: 48          H
 AND #&FE                     ; C0A7: 29 FE       ).
 STA L0001                    ; C0A9: 85 01       ..
.CC0AB
 TXA                          ; C0AB: 8A          .
.sub_CC0AC
LC0AD = sub_CC0AC+1
LC0AE = sub_CC0AC+2
 EOR L0D00                    ; C0AC: 4D 00 0D    M..
.sub_CC0AF
LC0B0 = sub_CC0AF+1
LC0B1 = sub_CC0AF+2
 STA L0D00                    ; C0AF: 8D 00 0D    ...
 INC LC0AD                    ; C0B2: EE AD C0    ...
 INC LC0B0                    ; C0B5: EE B0 C0    ...
 BNE CC0AB                    ; C0B8: D0 F1       ..
 INC LC0AE                    ; C0BA: EE AE C0    ...
 INC LC0B1                    ; C0BD: EE B1 C0    ...
 LDA LC0AE                    ; C0C0: AD AE C0    ...
 CMP #&40 ; '@'               ; C0C3: C9 40       .@
 BNE CC0AB                    ; C0C5: D0 E4       ..
 PLA                          ; C0C7: 68          h
 STA L0001                    ; C0C8: 85 01       ..
 RTS                          ; C0CA: 60          `

.CC0CB
 LDA #4                       ; C0CB: A9 04       ..
 STA L0288                    ; C0CD: 8D 88 02    ...
 JMP L3F00                    ; C0D0: 4C 00 3F    L.?

.sub_CC0D3
 JSR fast47                   ; C0D3: 20 EF C2     ..
 JSR fast46                   ; C0D6: 20 C5 C2     ..
 RTS                          ; C0D9: 60          `

.CC0DA
 LDA #6                       ; C0DA: A9 06       ..
 STA L0031                    ; C0DC: 85 31       .1
 JSR LF50A                    ; C0DE: 20 0A F5     ..
.CC0E1
 BVC CC0E1                    ; C0E1: 50 FE       P.
 CLV                          ; C0E3: B8          .
 LDA L1C01                    ; C0E4: AD 01 1C    ...
 STA L0600,Y                  ; C0E7: 99 00 06    ...
 INY                          ; C0EA: C8          .
 BNE CC0E1                    ; C0EB: D0 F4       ..
 LDY #&BA                     ; C0ED: A0 BA       ..
.CC0EF
 BVC CC0EF                    ; C0EF: 50 FE       P.
 CLV                          ; C0F1: B8          .
 LDA L1C01                    ; C0F2: AD 01 1C    ...
 STA L0100,Y                  ; C0F5: 99 00 01    ...
 INY                          ; C0F8: C8          .
 BNE CC0EF                    ; C0F9: D0 F4       ..
 JSR LF8E0                    ; C0FB: 20 E0 F8     ..
 LDA L0038                    ; C0FE: A5 38       .8
 CMP L0047                    ; C100: C5 47       .G
 BEQ CC108                    ; C102: F0 04       ..
 LDA #4                       ; C104: A9 04       ..
 BNE CC147                    ; C106: D0 3F       .?             ; ALWAYS branch

.CC108
 JSR LF5E9                    ; C108: 20 E9 F5     ..
 CMP L003A                    ; C10B: C5 3A       .:
 BEQ CC113                    ; C10D: F0 04       ..
 LDA #5                       ; C10F: A9 05       ..
 BNE CC147                    ; C111: D0 34       .4             ; ALWAYS branch

.CC113
 LDA L0601                    ; C113: AD 01 06    ...
 STA L0007                    ; C116: 85 07       ..
 LDY #2                       ; C118: A0 02       ..
 LDX #&FF                     ; C11A: A2 FF       ..
 LDA L0600                    ; C11C: AD 00 06    ...
 BEQ CC124                    ; C11F: F0 03       ..
 STX L0601                    ; C121: 8E 01 06    ...
.CC124
 INC L0601                    ; C124: EE 01 06    ...
.loop_CC127
 LDX L0600,Y                  ; C127: BE 00 06    ...
 CPX #1                       ; C12A: E0 01       ..
 BNE CC131                    ; C12C: D0 03       ..
 JSR L0382                    ; C12E: 20 82 03     ..
.CC131
 JSR L0382                    ; C131: 20 82 03     ..
 INY                          ; C134: C8          .
 CPY L0601                    ; C135: CC 01 06    ...
 BNE loop_CC127               ; C138: D0 ED       ..
 LDA L0600                    ; C13A: AD 00 06    ...
 BEQ CC14D                    ; C13D: F0 0E       ..
 CMP L0006                    ; C13F: C5 06       ..
 STA L0006                    ; C141: 85 06       ..
 BEQ CC14A                    ; C143: F0 05       ..
 LDA #1                       ; C145: A9 01       ..
.CC147
 JMP LF969                    ; C147: 4C 69 F9    Li.

.CC14A
 JMP L0304                    ; C14A: 4C 04 03    L..

.CC14D
 LDX #1                       ; C14D: A2 01       ..
 JSR L0382                    ; C14F: 20 82 03     ..
 LDX #2                       ; C152: A2 02       ..
 JSR L0382                    ; C154: 20 82 03     ..
 LDA #&7F                     ; C157: A9 7F       ..
 JMP LF969                    ; C159: 4C 69 F9    Li.

.loop_CC15C
 BIT L1800                    ; C15C: 2C 00 18    ,..
 BPL loop_CC15C               ; C15F: 10 FB       ..
 LDA #&10                     ; C161: A9 10       ..
 STA L1800                    ; C163: 8D 00 18    ...
.loop_CC166
 BIT L1800                    ; C166: 2C 00 18    ,..
 BMI loop_CC166               ; C169: 30 FB       0.
 TXA                          ; C16B: 8A          .
 LSR A                        ; C16C: 4A          J
 LSR A                        ; C16D: 4A          J
 LSR A                        ; C16E: 4A          J
 LSR A                        ; C16F: 4A          J
 STA L1800                    ; C170: 8D 00 18    ...
 ASL A                        ; C173: 0A          .
 AND #&0F                     ; C174: 29 0F       ).
 NOP                          ; C176: EA          .
 STA L1800                    ; C177: 8D 00 18    ...
 TXA                          ; C17A: 8A          .
 AND #&0F                     ; C17B: 29 0F       ).
 NOP                          ; C17D: EA          .
 STA L1800                    ; C17E: 8D 00 18    ...
 ASL A                        ; C181: 0A          .
 AND #&0F                     ; C182: 29 0F       ).
 NOP                          ; C184: EA          .
 STA L1800                    ; C185: 8D 00 18    ...
 LDA #&0F                     ; C188: A9 0F       ..
 NOP                          ; C18A: EA          .
 NOP                          ; C18B: EA          .
 STA L1800                    ; C18C: 8D 00 18    ...
 RTS                          ; C18F: 60          `

 JSR LD042                    ; C190: 20 42 D0     B.
.sub_CC193
LC194 = sub_CC193+1
 LDA #&FF                     ; C193: A9 FF       ..
 STA L0006                    ; C195: 85 06       ..
.sub_CC197
LC198 = sub_CC197+1
 LDA #&FF                     ; C197: A9 FF       ..
 STA L0007                    ; C199: 85 07       ..
.loop_CC19B
 LDA #&E0                     ; C19B: A9 E0       ..
 STA L0000                    ; C19D: 85 00       ..
.loop_CC19F
 LDA L0000                    ; C19F: A5 00       ..
 BMI loop_CC19F               ; C1A1: 30 FC       0.
 CMP #&7F                     ; C1A3: C9 7F       ..
 BEQ CC1A9                    ; C1A5: F0 02       ..
 BCC loop_CC19B               ; C1A7: 90 F2       ..
.CC1A9
 JMP LD048                    ; C1A9: 4C 48 D0    LH.

.fast21
 LDA #&0F                     ; C1AC: A9 0F       ..
 STA LDD00                    ; C1AE: 8D 00 DD    ...
.loop_CC1B1
 LDA LDD00                    ; C1B1: AD 00 DD    ...
 BPL loop_CC1B1               ; C1B4: 10 FB       ..
.loop_CC1B6
 LDA LD012                    ; C1B6: AD 12 D0    ...
 CMP #&31 ; '1'               ; C1B9: C9 31       .1
 BCC CC1C3                    ; C1BB: 90 06       ..
 AND #6                       ; C1BD: 29 06       ).
 CMP #2                       ; C1BF: C9 02       ..
 BEQ loop_CC1B6               ; C1C1: F0 F3       ..
.CC1C3
 LDA #7                       ; C1C3: A9 07       ..
 STA LDD00                    ; C1C5: 8D 00 DD    ...
 NOP                          ; C1C8: EA          .
 NOP                          ; C1C9: EA          .
 NOP                          ; C1CA: EA          .
 NOP                          ; C1CB: EA          .
 NOP                          ; C1CC: EA          .
 NOP                          ; C1CD: EA          .
 NOP                          ; C1CE: EA          .
 NOP                          ; C1CF: EA          .
 NOP                          ; C1D0: EA          .
 NOP                          ; C1D1: EA          .
 NOP                          ; C1D2: EA          .
 LDX LDD00                    ; C1D3: AE 00 DD    ...
 LDA L0100,X                  ; C1D6: BD 00 01    ...
 NOP                          ; C1D9: EA          .
 LDX LDD00                    ; C1DA: AE 00 DD    ...
 ORA L0108,X                  ; C1DD: 1D 08 01    ...
 NOP                          ; C1E0: EA          .
 LDX LDD00                    ; C1E1: AE 00 DD    ...
 ORA L0110,X                  ; C1E4: 1D 10 01    ...
 NOP                          ; C1E7: EA          .
 LDX LDD00                    ; C1E8: AE 00 DD    ...
 ORA L0118,X                  ; C1EB: 1D 18 01    ...
 RTS                          ; C1EE: 60          `

 LDA #0                       ; C1EF: A9 00       ..
 STA L0043                    ; C1F1: 85 43       .C
.CC1F3
 JSR fast43                   ; C1F3: 20 8D C2     ..
 LDA #&57 ; 'W'               ; C1F6: A9 57       .W
 JSR LEDDD                    ; C1F8: 20 DD ED     ..
 LDA L0043                    ; C1FB: A5 43       .C
 JSR LEDDD                    ; C1FD: 20 DD ED     ..
 LDA #3                       ; C200: A9 03       ..
 JSR LEDDD                    ; C202: 20 DD ED     ..
 LDA #&20 ; ' '               ; C205: A9 20       .
 JSR LEDDD                    ; C207: 20 DD ED     ..
 LDY L0043                    ; C20A: A4 43       .C
 CLC                          ; C20C: 18          .
 LDA L0043                    ; C20D: A5 43       .C
 ADC #&20 ; ' '               ; C20F: 69 20       i
 STA L0043                    ; C211: 85 43       .C
.loop_CC213
 LDA CC0DA,Y                  ; C213: B9 DA C0    ...
 JSR LEDDD                    ; C216: 20 DD ED     ..
 INY                          ; C219: C8          .
 CPY L0043                    ; C21A: C4 43       .C
 BNE loop_CC213               ; C21C: D0 F5       ..
 JSR LFFCC                    ; C21E: 20 CC FF     ..
 LDA L0043                    ; C221: A5 43       .C
 CMP #&D2                     ; C223: C9 D2       ..
 BCC CC1F3                    ; C225: 90 CC       ..
 JSR fast43                   ; C227: 20 8D C2     ..
 LDA #&45 ; 'E'               ; C22A: A9 45       .E
 JSR LEDDD                    ; C22C: 20 DD ED     ..
 LDA #&B6                     ; C22F: A9 B6       ..
 JSR LEDDD                    ; C231: 20 DD ED     ..
 LDA #3                       ; C234: A9 03       ..
 JSR LEDDD                    ; C236: 20 DD ED     ..
 JSR LFFCC                    ; C239: 20 CC FF     ..
 LDA LDD00                    ; C23C: AD 00 DD    ...
 AND #7                       ; C23F: 29 07       ).
 STA L0044                    ; C241: 85 44       .D
 ORA #8                       ; C243: 09 08       ..
 STA L0043                    ; C245: 85 43       .C
 SEI                          ; C247: 78          x
 LDA L0001                    ; C248: A5 01       ..
 PHA                          ; C24A: 48          H
 AND #&FD                     ; C24B: 29 FD       ).
 STA L0001                    ; C24D: 85 01       ..
 JSR fast44                   ; C24F: 20 AD C2     ..
 LDY #0                       ; C252: A0 00       ..
.CC254
 JSR sub_CC30A                ; C254: 20 0A C3     ..
 JSR fast21                   ; C257: 20 AC C1     ..
 CMP #1                       ; C25A: C9 01       ..
 BNE CC265                    ; C25C: D0 07       ..
 JSR fast21                   ; C25E: 20 AC C1     ..
 CMP #1                       ; C261: C9 01       ..
 BNE CC26E                    ; C263: D0 09       ..
.CC265
 STA (L00AE),Y                ; C265: 91 AE       ..
 INY                          ; C267: C8          .
 BNE CC254                    ; C268: D0 EA       ..
 INC L00AF                    ; C26A: E6 AF       ..
 BNE CC254                    ; C26C: D0 E6       ..
.CC26E
 LDA L0044                    ; C26E: A5 44       .D
 STA LC32F                    ; C270: 8D 2F C3    ./.
 PLA                          ; C273: 68          h
 STA L0001                    ; C274: 85 01       ..
 JSR LF646                    ; C276: 20 46 F6     F.
.loop_CC279
 LDA LD011                    ; C279: AD 11 D0    ...
 BPL loop_CC279               ; C27C: 10 FB       ..
 JSR LFDA3                    ; C27E: 20 A3 FD     ..
 LDA LDD00                    ; C281: AD 00 DD    ...
 AND #&FF                     ; C284: 29 FF       ).
 ORA LC32F                    ; C286: 0D 2F C3    ./.
 STA LDD00                    ; C289: 8D 00 DD    ...
 RTS                          ; C28C: 60          `

.fast43
 LDA #0                       ; C28D: A9 00       ..
 JSR KERNALSETNAM             ; C28F: 20 BD FF     ..
 LDA #&0F                     ; C292: A9 0F       ..
 TAY                          ; C294: A8          .              ; Y=&0F
 LDX #8                       ; C295: A2 08       ..
 JSR KERNALSETLFS             ; C297: 20 BA FF     ..
 JSR LFFC0                    ; C29A: 20 C0 FF     ..
 LDX #&0F                     ; C29D: A2 0F       ..
 JSR LFFC9                    ; C29F: 20 C9 FF     ..
 LDA #&4D ; 'M'               ; C2A2: A9 4D       .M
 JSR KERNALCHROUT             ; C2A4: 20 D2 FF     ..
 LDA #&2D ; '-'               ; C2A7: A9 2D       .-
 JSR KERNALCHROUT             ; C2A9: 20 D2 FF     ..
 RTS                          ; C2AC: 60          `

.fast44
 JSR fast21                   ; C2AD: 20 AC C1     ..
 STA L00AE                    ; C2B0: 85 AE       ..
 STA L032C                    ; C2B2: 8D 2C 03    .,.
 CMP #1                       ; C2B5: C9 01       ..
 BNE CC2BC                    ; C2B7: D0 03       ..
 JSR fast21                   ; C2B9: 20 AC C1     ..
.CC2BC
 JSR fast21                   ; C2BC: 20 AC C1     ..
 STA L00AF                    ; C2BF: 85 AF       ..
 STA L032D                    ; C2C1: 8D 2D 03    .-.
 RTS                          ; C2C4: 60          `

.fast46
 LDA #&EF                     ; C2C5: A9 EF       ..
 STA L0330                    ; C2C7: 8D 30 03    .0.
 LDA #&C1                     ; C2CA: A9 C1       ..
 STA L0331                    ; C2CC: 8D 31 03    .1.
.fast46a
 LDA #&DA                     ; C2CF: A9 DA       ..
 STA L032A                    ; C2D1: 8D 2A 03    .*.
 LDA #&C2                     ; C2D4: A9 C2       ..
 STA L032B                    ; C2D6: 8D 2B 03    .+.
 RTS                          ; C2D9: 60          `

 PHP                          ; C2DA: 08          .
 SEI                          ; C2DB: 78          x
 LDA L0001                    ; C2DC: A5 01       ..
 PHA                          ; C2DE: 48          H
 AND #&FD                     ; C2DF: 29 FD       ).
 ORA #5                       ; C2E1: 09 05       ..
 STA L0001                    ; C2E3: 85 01       ..
 JSR fast21                   ; C2E5: 20 AC C1     ..
 TAY                          ; C2E8: A8          .
 PLA                          ; C2E9: 68          h
 STA L0001                    ; C2EA: 85 01       ..
 TYA                          ; C2EC: 98          .
 PLP                          ; C2ED: 28          (
 RTS                          ; C2EE: 60          `

.fast47
 LDX #0                       ; C2EF: A2 00       ..
 LDY #0                       ; C2F1: A0 00       ..
.loop_CC2F3
 LDA #8                       ; C2F3: A9 08       ..
 STA LC32F                    ; C2F5: 8D 2F C3    ./.
 LDA fastTrackSector,X        ; C2F8: BD 13 C3    ...
.loop_CC2FB
 STA L0100,Y                  ; C2FB: 99 00 01    ...
 INY                          ; C2FE: C8          .
 DEC LC32F                    ; C2FF: CE 2F C3    ./.
 BNE loop_CC2FB               ; C302: D0 F7       ..
 INX                          ; C304: E8          .
 CPX #&1C                     ; C305: E0 1C       ..
 BCC loop_CC2F3               ; C307: 90 EA       ..
 RTS                          ; C309: 60          `

.sub_CC30A
 LDA LD012                    ; C30A: AD 12 D0    ...
 AND #8                       ; C30D: 29 08       ).
 STA LD020                    ; C30F: 8D 20 D0    . .
 RTS                          ; C312: 60          `

.fastTrackSector
 EQUB &A0, &50, &0A,   5,   0 ; C313: A0 50 0A... .P.
 EQUB   0,   0,   0, &20, &10 ; C318: 00 00 00... ...
 EQUB   2,   1, &FF, &FF, &FF ; C31D: 02 01 FF... ...
 EQUB &FF, &80, &40,   8,   4 ; C322: FF 80 40... ..@
 EQUB &FF, &FF, &FF, &FF,   0 ; C327: FF FF FF... ...
 EQUB   0,   0,   0           ; C32C: 00 00 00    ...
.LC32F
 EQUB &FF                     ; C32F: FF          .

.OfferFastLoader
 LDA LD011                    ; C330: AD 11 D0    ...
 BPL OfferFastLoader          ; C333: 10 FB       ..
 LDA #2                       ; C335: A9 02       ..
 STA LD020                    ; C337: 8D 20 D0    . .
 STA LD021                    ; C33A: 8D 21 D0    .!.
 LDA fastLoaderOffered        ; C33D: AD 73 C3    .s.
 BNE setf2                    ; C340: D0 1C       ..
 INC fastLoaderOffered        ; C342: EE 73 C3    .s.
 LDA #&74 ; 't'               ; C345: A9 74       .t
 STA L0003                    ; C347: 85 03       ..
 LDA #&C3                     ; C349: A9 C3       ..
 STA L0004                    ; C34B: 85 04       ..
 JSR PrintString              ; C34D: 20 66 C3     f.
.loop_CC350
 JSR KERNALGETIN              ; C350: 20 E4 FF     ..
 CMP #&4E ; 'N'               ; C353: C9 4E       .N
 BEQ setf2                    ; C355: F0 07       ..
 CMP #&59 ; 'Y'               ; C357: C9 59       .Y
 BNE loop_CC350               ; C359: D0 F5       ..
 JSR sub_CC0D3                ; C35B: 20 D3 C0     ..
.setf2
 LDA #&23 ; '#'               ; C35E: A9 23       .#
 STA L0003                    ; C360: 85 03       ..
 LDA #&C4                     ; C362: A9 C4       ..
 STA L0004                    ; C364: 85 04       ..
.PrintString
 LDY #0                       ; C366: A0 00       ..
.loop_CC368
 LDA (L0003),Y                ; C368: B1 03       ..
 BEQ return_1                 ; C36A: F0 06       ..
 JSR KERNALCHROUT             ; C36C: 20 D2 FF     ..
 INY                          ; C36F: C8          .
 BNE loop_CC368               ; C370: D0 F6       ..
.return_1
 RTS                          ; C372: 60          `

.fastLoaderOffered
 EQUB 0                       ; C373: 00          .
.loaderScreens
 EQUB &93, &96, &8E, 8        ; C374: 93 96 8E... ...
 EQUS "PBJ                "   ; C378: 50 42 4A... PBJ
 EQUS "                GMA"   ; C38B: 20 20 20...
 EQUS "86"                    ; C39E: 38 36       86
 EQUB &11, &11, &11, &11, &11 ; C3A0: 11 11 11... ...
 EQUB &11, &11, &11, &11      ; C3A5: 11 11 11... ...
.promptText
 EQUB &9E                     ; C3A9: 9E          .
 EQUS " DO YOU WANT TO USE"   ; C3AA: 20 44 4F...  DO
 EQUB &0D, &0D                ; C3BD: 0D 0D       ..
 EQUS " THE FAST LOADER? ("   ; C3BF: 20 54 48...  TH
 EQUS "Y/N)"                  ; C3D2: 59 2F 4E... Y/N
 EQUB &0D, &0D, &0D, &0D      ; C3D6: 0D 0D 0D... ...
 EQUS " THE FAST LOAD OPTI"   ; C3DA: 20 54 48...  TH
 EQUS "ON WILL"               ; C3ED: 4F 4E 20... ON
 EQUB &0D                     ; C3F4: 0D          .
 EQUS " ONLY WORK ON PERFE"   ; C3F5: 20 4F 4E...  ON
 EQUS "CTLY"                  ; C408: 43 54 4C... CTL
 EQUB &0D                     ; C40C: 0D          .
 EQUS " ALIGNED DISK DRIVE"   ; C40D: 20 41 4C...  AL
 EQUS "S."                    ; C420: 53 2E       S.
 EQUB 0, &93, &96, &8E, 8     ; C422: 00 93 96... ...
 EQUS "PBJ                "   ; C427: 50 42 4A... PBJ
 EQUS "                GMA"   ; C43A: 20 20 20...
 EQUS "87"                    ; C44D: 38 37       87
 EQUB &11, &11, &11, &11, &11 ; C44F: 11 11 11... ...
 EQUB &11, &11, &11, &11, &9E ; C454: 11 11 11... ...
 EQUS "              LOADI"   ; C459: 20 20 20...
 EQUS "NG"                    ; C46C: 4E 47       NG
 EQUB &0D, &0D                ; C46E: 0D 0D       ..
 EQUS "              SENTR"   ; C470: 20 20 20...
 EQUS "Y.  "                  ; C483: 59 2E 20... Y.
 EQUB &0D, &0D, 0             ; C487: 0D 0D 00    ...
.pydis_end


SAVE "null.bin", pydis_start, pydis_end
