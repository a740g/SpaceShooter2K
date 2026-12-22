'-----------------------------------------------------------------------------------------------------------------------
' Graphics - Public graphics API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST GRAPHICS_SCREEN_WIDTH& = 640& ' width for the display mode
CONST GRAPHICS_SCREEN_HEIGHT& = 480& ' height for the display mode
CONST GRAPHICS_FADE_FPS& = 120& ' how fast do we want our screen fades

DECLARE SUB Graphics_FadeScreen (fadeIn AS _BYTE, framesPerSecond AS _UNSIGNED INTEGER, stopPercent AS _BYTE)
DECLARE FUNCTION Graphics_LoadImage (fileName AS STRING, isIndexed AS _BYTE, options AS STRING, transparentColor AS _INTEGER64) AS LONG
DECLARE SUB Graphics_DrawCenteredText (text AS STRING, y AS LONG, textColor AS _UNSIGNED LONG)
DECLARE SUB Graphics_DrawText (text AS STRING, x AS LONG, y AS LONG, textColor AS _UNSIGNED LONG)
