'-----------------------------------------------------------------------------------------------------------------------
' Extended graphics routines
' Copyright (c) 2026 Samuel Gomes
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

' This matches the QB64 BGRA 32-bit style color for little endian systems
TYPE Graphics_BGRA
    b AS _UNSIGNED _BYTE
    g AS _UNSIGNED _BYTE
    r AS _UNSIGNED _BYTE
    a AS _UNSIGNED _BYTE
END TYPE

' @brief Fades the current _DEST to/from black.
' @param isIn _TRUE for fade-in, _FALSE for fade-out.
' @param maxFPS Target frame rate during the fade animation.
' @param stopPercent Percentage (0-100) at which to stop early (for partial fades).
SUB Graphics_FadeScreen (isIn AS _BYTE, maxFPS AS _UNSIGNED INTEGER, stopPercent AS _BYTE)
    DIM AS LONG dspImg, tmpImg

    dspImg = _DISPLAY ' Get the image handle of the screen being displayed

    ' We'll draw a filled rectangle over the screen with varying aplha values
    ' Make a copy of the destination image
    tmpImg = _COPYIMAGE(_DEST)

    DIM maxX AS LONG: maxX = _WIDTH(tmpImg) - 1
    DIM maxY AS LONG: maxY = _HEIGHT(tmpImg) - 1

    DIM i AS LONG
    FOR i = 0 TO 255
        IF stopPercent < (i * 100) \ 255 THEN EXIT FOR ' bail if < 100% we hit the limit

        ' Stretch and blit the image to the screen
        _PUTIMAGE , tmpImg, _DISPLAY

        IF isIn THEN
            LINE (0, 0)-(maxX, maxY), _RGBA32(0, 0, 0, 255 - i), BF
        ELSE
            LINE (0, 0)-(maxX, maxY), _RGBA32(0, 0, 0, i), BF
        END IF

        _DISPLAY

        IF maxFPS > 0 THEN _LIMIT maxFPS
    NEXT i

    _FREEIMAGE tmpImg
END SUB

' Loads an image and returns and image handle
' fileName - filename or memory buffer of the image
' is8bpp - image will be loaded as an 8-bit image if this is true (not supported by hardware images)
' isHardware - image will be loaded as a hardware image (is8bpp must not be true for this to work)
' otherOptions - other image loading options like "memory", "adaptive" and the various image scalers
' transparentColor - if this is >= 0 then the color specified by this becomes the transparency color key
FUNCTION Graphics_LoadImage (fileName AS STRING, is8bpp AS _BYTE, isHardware AS _BYTE, otherOptions AS STRING, transparentColor AS _INTEGER64) AS LONG
    DIM handle AS LONG

    IF is8bpp THEN
        handle = _LOADIMAGE(fileName, 256, otherOptions)
    ELSE
        handle = _LOADIMAGE(fileName, 32, otherOptions)
    END IF

    IF handle < -1 THEN
        IF transparentColor >= 0 THEN _CLEARCOLOR transparentColor, handle

        IF isHardware THEN
            DIM handleHW AS LONG: handleHW = _COPYIMAGE(handle, 33)
            _FREEIMAGE handle
            handle = handleHW
        END IF
    END IF

    Graphics_LoadImage = handle
END FUNCTION
