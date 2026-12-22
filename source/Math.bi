'-----------------------------------------------------------------------------------------------------------------------
' Math - Public math API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

TYPE Math_Rect
    l AS LONG
    t AS LONG
    r AS LONG
    b AS LONG
END TYPE

''' @brief Generates a random integer within an inclusive range.
''' @param minimum Inclusive lower bound.
''' @param maximum Inclusive upper bound, greater than or equal to minimum.
''' @return A random integer between minimum and maximum.
DECLARE FUNCTION Math_GetRandomBetween (minimum AS LONG, maximum AS LONG) AS LONG

''' @brief Tests two axis-aligned rectangles for intersection, including touching edges.
''' @param firstRect Bounds of the first rectangle.
''' @param secondRect Bounds of the second rectangle.
''' @return _TRUE if the rectangles intersect, otherwise _FALSE.
DECLARE FUNCTION Math_CheckRectIntersection (firstRect AS Math_Rect, secondRect AS Math_Rect) AS _BYTE
