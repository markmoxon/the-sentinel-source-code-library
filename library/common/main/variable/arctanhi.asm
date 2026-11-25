\ ******************************************************************************
\
\       Name: arctanHi
\       Type: Variable
\   Category: Maths (Geometry)
\    Summary: Table for arctan values when calculating yaw angles (high byte)
\  Deep dive: Trigonometry in 8-bit assembly
\             Converting coordinates to angles
\
\ ******************************************************************************

.arctanHi

 FOR I%, 0, 256

  EQUB HI(INT(0.5 + 32 * ATN(I% / 256) * 256 / ATN(1)))

 NEXT

