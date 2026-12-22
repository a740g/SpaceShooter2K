'-----------------------------------------------------------------------------------------------------------------------
' Game - Public game lifecycle and frame API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST GAME_UPDATES_PER_SECOND& = 52&

DIM Game_IsStarted AS _BYTE

''' @brief Initializes the game and runs the main input, gameplay and display loop.
DECLARE SUB Game_Run ()

''' @brief Starts a new run, shows the introduction and loads the first level.
DECLARE SUB Game_Start ()

''' @brief Saves configuration, presents the credits, releases resources and exits the game.
DECLARE SUB Game_Exit ()

''' @brief Toggles the normal game frame-rate limit.
DECLARE SUB Game_ToggleFrameRateLimit ()

''' @brief Requests a fade-in for the next fully rendered game or menu scene.
DECLARE SUB Game_RequestFadeIn ()

''' @brief Updates gameplay and draws one frame of the bomb flash.
''' @param screenMaxX Inclusive horizontal screen boundary in pixels.
''' @param screenMaxY Inclusive vertical screen boundary in pixels.
''' @param opacity Flash opacity from 0 to 255.
''' @param whiteFlash _TRUE for a white flash or _FALSE for a red flash.
''' @note Preserves the bomb sequence's update order, including collision checks before scene rendering.
DECLARE SUB Game_UpdateBombFrame (screenMaxX AS LONG, screenMaxY AS LONG, opacity AS LONG, whiteFlash AS _BYTE)
