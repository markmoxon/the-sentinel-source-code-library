\ ******************************************************************************
\
\       Name: tanHalfAngle
\       Type: Variable
\   Category: Maths (Geometry)
\    Summary: Table for hypotenuse lengths given the tangent of an angle
\  Deep dive: Calculating the hypotenuse
\
\ ------------------------------------------------------------------------------
\
\ Given the tangent of an angle, X = tan(theta), this table contains the
\ following at index X:
\
\   tanHalfAngle,X = 2 * tan(theta / 2)
\
\ The table contains lookup values for indexes 0 to 128, which correspond to
\ theta angles of 0 to 45 degrees.
\
\ This allows us to approximate the length of the hypotenuse of a triangle with
\ angle theta, adjacent side a and opposite side b, as follows:
\
\   h =~ a + b * tan(theta / 2)
\
\ ******************************************************************************

.tanHalfAngle

 EQUB 0

 FOR I%, 1, 128

  EQUB INT(0.5 + 2 * 256 * TAN(ATN(I% / 128) / 2))

 NEXT

