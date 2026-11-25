\ ******************************************************************************
\
\       Name: objPointHeight
\       Type: Variable
\   Category: Drawing 3D objects
\    Summary: The height of each of the points in each of the 3D objects,
\             relative to the object's origin
\  Deep dive: 3D object definitions
\
\ ------------------------------------------------------------------------------
\
\ The height is stored as follows:
\
\   * Bit 7 contains the sign bit
\
\   * Bits 0 to 6 contain half the magnitude of the height
\
\ ******************************************************************************

.objPointHeight

 EQUB 240               \ Point   0: yaw = 207, distance =  20, height = -112
 EQUB 240               \ Point   1: yaw =  49, distance =  20, height = -112
 EQUB 240               \ Point   2: yaw =  95, distance =  27, height = -112
 EQUB 240               \ Point   3: yaw = 161, distance =  27, height = -112
 EQUB 184               \ Point   4: yaw = 217, distance =  31, height =  -56
 EQUB 184               \ Point   5: yaw =  39, distance =  31, height =  -56
 EQUB 184               \ Point   6: yaw =  87, distance =  35, height =  -56
 EQUB 184               \ Point   7: yaw = 169, distance =  35, height =  -56
 EQUB 184               \ Point   8: yaw = 203, distance =  42, height =  -56
 EQUB 184               \ Point   9: yaw =   0, distance =  32, height =  -56
 EQUB 184               \ Point  10: yaw =  53, distance =  42, height =  -56
 EQUB 184               \ Point  11: yaw =  85, distance =  48, height =  -56
 EQUB 184               \ Point  12: yaw = 171, distance =  48, height =  -56
 EQUB 146               \ Point  13: yaw = 197, distance =  52, height =  -18
 EQUB 146               \ Point  14: yaw =  59, distance =  52, height =  -18
 EQUB 146               \ Point  15: yaw =  82, distance =  56, height =  -18
 EQUB 146               \ Point  16: yaw = 174, distance =  56, height =  -18
 EQUB 138               \ Point  17: yaw =   0, distance =   0, height =  -10
 EQUB 139               \ Point  18: yaw = 236, distance =  19, height =  -11
 EQUB 139               \ Point  19: yaw =  20, distance =  19, height =  -11
 EQUB 139               \ Point  20: yaw =  99, distance =  29, height =  -11
 EQUB 139               \ Point  21: yaw = 157, distance =  29, height =  -11
 EQUB   8               \ Point  22: yaw = 192, distance =  12, height =   +8
 EQUB   8               \ Point  23: yaw =  64, distance =  12, height =   +8
 EQUB   8               \ Point  24: yaw = 105, distance =  19, height =   +8
 EQUB   8               \ Point  25: yaw = 151, distance =  19, height =   +8
 EQUB 131               \ Point  26: yaw =  33, distance =  28, height =   -3
 EQUB 131               \ Point  27: yaw = 223, distance =  28, height =   -3
 EQUB 149               \ Point  28: yaw =   0, distance =  32, height =  -21
 EQUB 240               \ Point  29: yaw = 218, distance =  42, height = -112
 EQUB 240               \ Point  30: yaw =  38, distance =  42, height = -112
 EQUB 240               \ Point  31: yaw =  90, distance =  42, height = -112
 EQUB 240               \ Point  32: yaw = 166, distance =  42, height = -112
 EQUB 152               \ Point  33: yaw = 245, distance =  50, height =  -24
 EQUB 152               \ Point  34: yaw =  11, distance =  50, height =  -24
 EQUB 155               \ Point  35: yaw =  64, distance =  54, height =  -27
 EQUB 155               \ Point  36: yaw =  90, distance =  42, height =  -27
 EQUB 155               \ Point  37: yaw = 166, distance =  42, height =  -27
 EQUB 155               \ Point  38: yaw = 192, distance =  54, height =  -27
 EQUB 136               \ Point  39: yaw = 218, distance =  34, height =   -8
 EQUB 136               \ Point  40: yaw =  38, distance =  34, height =   -8
 EQUB 136               \ Point  41: yaw =  90, distance =  34, height =   -8
 EQUB 136               \ Point  42: yaw = 166, distance =  34, height =   -8
 EQUB 136               \ Point  43: yaw = 245, distance =  64, height =   -8
 EQUB 136               \ Point  44: yaw =  11, distance =  64, height =   -8
 EQUB   1               \ Point  45: yaw = 248, distance =  63, height =   +1
 EQUB   1               \ Point  46: yaw =   8, distance =  63, height =   +1
 EQUB   8               \ Point  47: yaw = 226, distance =  34, height =   +8
 EQUB   8               \ Point  48: yaw =  30, distance =  34, height =   +8
 EQUB   5               \ Point  49: yaw =  92, distance =  31, height =   +5
 EQUB   5               \ Point  50: yaw = 164, distance =  31, height =   +5
 EQUB 240               \ Point  51: yaw = 224, distance =  24, height = -112
 EQUB 240               \ Point  52: yaw =  32, distance =  24, height = -112
 EQUB 240               \ Point  53: yaw =  96, distance =  24, height = -112
 EQUB 240               \ Point  54: yaw = 160, distance =  24, height = -112
 EQUB 200               \ Point  55: yaw = 224, distance =  24, height =  -72
 EQUB 200               \ Point  56: yaw =  32, distance =  24, height =  -72
 EQUB 200               \ Point  57: yaw =  96, distance =  24, height =  -72
 EQUB 200               \ Point  58: yaw = 160, distance =  24, height =  -72
 EQUB 200               \ Point  59: yaw =   0, distance = 104, height =  -72
 EQUB 200               \ Point  60: yaw =  32, distance = 104, height =  -72
 EQUB 200               \ Point  61: yaw =  64, distance = 104, height =  -72
 EQUB 200               \ Point  62: yaw =  96, distance = 104, height =  -72
 EQUB 200               \ Point  63: yaw = 128, distance = 104, height =  -72
 EQUB 200               \ Point  64: yaw = 160, distance = 104, height =  -72
 EQUB 200               \ Point  65: yaw = 192, distance = 104, height =  -72
 EQUB 200               \ Point  66: yaw = 224, distance = 104, height =  -72
 EQUB 120               \ Point  67: yaw =   0, distance =   0, height = +120
 EQUB 176               \ Point  68: yaw =   0, distance = 112, height =  -48
 EQUB 240               \ Point  69: yaw =  32, distance = 112, height = -112
 EQUB 176               \ Point  70: yaw =  64, distance = 112, height =  -48
 EQUB 240               \ Point  71: yaw =  96, distance = 112, height = -112
 EQUB 176               \ Point  72: yaw = 128, distance = 112, height =  -48
 EQUB 240               \ Point  73: yaw = 160, distance = 112, height = -112
 EQUB 176               \ Point  74: yaw = 192, distance = 112, height =  -48
 EQUB 240               \ Point  75: yaw = 224, distance = 112, height = -112
 EQUB 240               \ Point  76: yaw =   0, distance =  52, height = -112
 EQUB 240               \ Point  77: yaw =  89, distance =  68, height = -112
 EQUB 240               \ Point  78: yaw = 167, distance =  68, height = -112
 EQUB 188               \ Point  79: yaw = 128, distance =  26, height =  -60
 EQUB 188               \ Point  80: yaw = 114, distance =  41, height =  -60
 EQUB 188               \ Point  81: yaw = 142, distance =  41, height =  -60
 EQUB 138               \ Point  82: yaw = 225, distance =  12, height =  -10
 EQUB 138               \ Point  83: yaw =  31, distance =  12, height =  -10
 EQUB   1               \ Point  84: yaw =  89, distance =  23, height =   +1
 EQUB   1               \ Point  85: yaw = 167, distance =  23, height =   +1
 EQUB 136               \ Point  86: yaw = 213, distance =  46, height =   -8
 EQUB 142               \ Point  87: yaw = 246, distance =  54, height =  -14
 EQUB 142               \ Point  88: yaw =  10, distance =  54, height =  -14
 EQUB 136               \ Point  89: yaw =  43, distance =  46, height =   -8
 EQUB 133               \ Point  90: yaw = 251, distance =  58, height =   -5
 EQUB 133               \ Point  91: yaw =   5, distance =  58, height =   -5
 EQUB   6               \ Point  92: yaw = 233, distance =  34, height =   +6
 EQUB   6               \ Point  93: yaw =  23, distance =  34, height =   +6
 EQUB 240               \ Point  94: yaw = 218, distance =  56, height = -112
 EQUB 240               \ Point  95: yaw =  38, distance =  56, height = -112
 EQUB 240               \ Point  96: yaw =  90, distance =  56, height = -112
 EQUB 240               \ Point  97: yaw = 166, distance =  56, height = -112
 EQUB 224               \ Point  98: yaw = 218, distance =  42, height =  -96
 EQUB 224               \ Point  99: yaw =  38, distance =  42, height =  -96
 EQUB 224               \ Point 100: yaw =  90, distance =  42, height =  -96
 EQUB 224               \ Point 101: yaw = 166, distance =  42, height =  -96
 EQUB 136               \ Point 102: yaw = 245, distance =  50, height =   -8
 EQUB 136               \ Point 103: yaw =  11, distance =  50, height =   -8
 EQUB 139               \ Point 104: yaw =  64, distance =  54, height =  -11
 EQUB 139               \ Point 105: yaw =  90, distance =  42, height =  -11
 EQUB 139               \ Point 106: yaw = 166, distance =  42, height =  -11
 EQUB 139               \ Point 107: yaw = 192, distance =  54, height =  -11
 EQUB   8               \ Point 108: yaw = 218, distance =  34, height =   +8
 EQUB   8               \ Point 109: yaw =  38, distance =  34, height =   +8
 EQUB   5               \ Point 110: yaw =  90, distance =  34, height =   +5
 EQUB   5               \ Point 111: yaw = 166, distance =  34, height =   +5
 EQUB   8               \ Point 112: yaw = 245, distance =  64, height =   +8
 EQUB   8               \ Point 113: yaw =  11, distance =  64, height =   +8
 EQUB   2               \ Point 114: yaw =  83, distance =  70, height =   +2
 EQUB   2               \ Point 115: yaw = 173, distance =  70, height =   +2
 EQUB  17               \ Point 116: yaw = 248, distance =  63, height =  +17
 EQUB  17               \ Point 117: yaw =   8, distance =  63, height =  +17
 EQUB  24               \ Point 118: yaw = 226, distance =  34, height =  +24
 EQUB  24               \ Point 119: yaw =  30, distance =  34, height =  +24
 EQUB  39               \ Point 120: yaw = 220, distance =  19, height =  +39
 EQUB  39               \ Point 121: yaw =  36, distance =  19, height =  +39
 EQUB  39               \ Point 122: yaw = 102, distance =  24, height =  +39
 EQUB  39               \ Point 123: yaw = 154, distance =  24, height =  +39
 EQUB 240               \ Point 124: yaw = 224, distance = 181, height = -112
 EQUB 240               \ Point 125: yaw =  32, distance = 181, height = -112
 EQUB 240               \ Point 126: yaw =  96, distance = 181, height = -112
 EQUB 240               \ Point 127: yaw = 160, distance = 181, height = -112
 EQUB  16               \ Point 128: yaw = 212, distance = 145, height =  +16
 EQUB  16               \ Point 129: yaw = 236, distance = 145, height =  +16
 EQUB  16               \ Point 130: yaw =  20, distance = 145, height =  +16
 EQUB  16               \ Point 131: yaw =  44, distance = 145, height =  +16
 EQUB  16               \ Point 132: yaw =  84, distance = 145, height =  +16
 EQUB  16               \ Point 133: yaw = 108, distance = 145, height =  +16
 EQUB  16               \ Point 134: yaw = 148, distance = 145, height =  +16
 EQUB  16               \ Point 135: yaw = 172, distance = 145, height =  +16
 EQUB 240               \ Point 136: yaw = 224, distance = 192, height = -112
 EQUB 240               \ Point 137: yaw = 253, distance = 136, height = -112
 EQUB 240               \ Point 138: yaw = 131, distance = 136, height = -112
 EQUB 240               \ Point 139: yaw = 160, distance = 192, height = -112
 EQUB 112               \ Point 140: yaw = 224, distance = 192, height = +112
 EQUB 112               \ Point 141: yaw = 253, distance = 136, height = +112
 EQUB 112               \ Point 142: yaw = 131, distance = 136, height = +112
 EQUB 112               \ Point 143: yaw = 160, distance = 192, height = +112
 EQUB 240               \ Point 144: yaw =   3, distance = 136, height = -112
 EQUB 240               \ Point 145: yaw =  32, distance = 192, height = -112
 EQUB 240               \ Point 146: yaw =  96, distance = 192, height = -112
 EQUB 240               \ Point 147: yaw = 125, distance = 136, height = -112
 EQUB 112               \ Point 148: yaw =   3, distance = 136, height = +112
 EQUB 112               \ Point 149: yaw =  32, distance = 192, height = +112
 EQUB 112               \ Point 150: yaw =  96, distance = 192, height = +112
 EQUB 112               \ Point 151: yaw = 125, distance = 136, height = +112
 EQUB 240               \ Point 152: yaw = 224, distance = 192, height = -112
 EQUB 240               \ Point 153: yaw =  32, distance = 192, height = -112
 EQUB 240               \ Point 154: yaw =  96, distance = 192, height = -112
 EQUB 240               \ Point 155: yaw = 160, distance = 192, height = -112
 EQUB 112               \ Point 156: yaw = 224, distance = 192, height = +112
 EQUB 112               \ Point 157: yaw =  32, distance = 192, height = +112
 EQUB 112               \ Point 158: yaw =  96, distance = 192, height = +112
 EQUB 112               \ Point 159: yaw = 160, distance = 192, height = +112

