\ ******************************************************************************
\
\       Name: arctanLo
\       Type: Variable
\   Category: Maths (Geometry)
\    Summary: Table for arctan values when calculating yaw angles (low byte)
\  Deep dive: Trigonometry in 8-bit assembly
\             Converting coordinates to angles
\
\ ******************************************************************************

.arctanLo

 FOR I%, 0, 256

  EQUB LO(INT(0.5 + 32 * ATN(I% / 256) * 256 / ATN(1)))

 NEXT

