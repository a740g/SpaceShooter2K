'-----------------------------------------------------------------------------------------------------------------------
' Graphics - Public graphics API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

$COLOR:32

CONST GRAPHICS_SCREEN_WIDTH& = 640& ' width for the display mode
CONST GRAPHICS_SCREEN_HEIGHT& = 480& ' height for the display mode
CONST GRAPHICS_FADE_FPS~% = 120~% ' how fast do we want our screen fades

''' @brief Fades the current destination image to or from black.
''' @param fadeIn _TRUE to fade in or _FALSE to fade out.
''' @param framesPerSecond Target animation frame rate. Zero disables the rate limit.
''' @param stopPercent Percentage of the fade to complete, from 0 to 100.
DECLARE SUB Graphics_FadeScreen (fadeIn AS _BYTE, framesPerSecond AS _UNSIGNED INTEGER, stopPercent AS _BYTE)

''' @brief Loads an indexed or 32-bit image and applies an optional transparency color key.
''' @param fileName Image path, or image data when MEMORY is selected in options.
''' @param isIndexed _TRUE for indexed color or _FALSE for 32-bit color.
''' @param options Additional QB64-PE image loading requirements.
''' @param transparentColor Transparency color key, or a negative value to leave transparency unchanged.
''' @return A valid image handle below -1 on success, or _INVALID_IMAGE on failure.
DECLARE FUNCTION Graphics_LoadImage (fileName AS STRING, isIndexed AS _BYTE, options AS STRING, transparentColor AS _INTEGER64) AS LONG

''' @brief Draws text horizontally centered in the game's display area.
''' @param text Text to draw.
''' @param y Vertical position in pixels.
''' @param textColor Packed 32-bit foreground color.
DECLARE SUB Graphics_DrawCenteredText (text AS STRING, y AS LONG, textColor AS _UNSIGNED LONG)

''' @brief Draws text at a pixel position in the current destination.
''' @param text Text to draw.
''' @param x Horizontal position in pixels.
''' @param y Vertical position in pixels.
''' @param textColor Packed 32-bit foreground color.
DECLARE SUB Graphics_DrawText (text AS STRING, x AS LONG, y AS LONG, textColor AS _UNSIGNED LONG)
