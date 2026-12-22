'-----------------------------------------------------------------------------------------------------------------------
' Input - Public game input API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

''' @brief Polls keyboard input and handles player controls, menu commands and pause transitions.
''' @return _TRUE when the player confirms ending the active run, otherwise _FALSE.
DECLARE FUNCTION Input_Poll () AS _BYTE

''' @brief Drains pending mouse events and clears buffered keyboard input.
DECLARE SUB Input_Clear ()
