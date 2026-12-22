'-----------------------------------------------------------------------------------------------------------------------
' Input - Public game input API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

''' @brief Polls keyboard, controller and mouse input for gameplay, menus and pause transitions.
''' @return _TRUE when the player confirms ending the active run, otherwise _FALSE.
DECLARE FUNCTION Input_Poll () AS _BYTE

''' @brief Clears pending input events and releases relative mouse capture.
DECLARE SUB Input_Clear ()

''' @brief Polls for a confirmation from the keyboard, controller or mouse.
''' @return _TRUE when a confirmation button or key has just been pressed.
DECLARE FUNCTION Input_ConfirmPressed () AS _BYTE

''' @brief Waits for a fresh confirmation while continuing to poll all enabled devices.
DECLARE SUB Input_WaitForConfirm ()

''' @brief Builds the continue prompt for the enabled control devices.
''' @return Prompt text for the current input settings.
DECLARE FUNCTION Input_GetConfirmPrompt () AS STRING
