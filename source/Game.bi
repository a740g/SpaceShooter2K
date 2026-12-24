'-----------------------------------------------------------------------------------------------------------------------
' Game - Public game lifecycle and frame API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST GAME_UPDATES_PER_SECOND& = 52&

DIM Game_IsStarted AS _BYTE

''' @brief Runs the fixed-step simulation and presents frames at the selected display rate.
DECLARE SUB Game_Run ()

''' @brief Starts a new run, shows the introduction and loads the first level.
DECLARE SUB Game_Start ()

''' @brief Saves configuration, presents the credits, releases resources and exits the game.
DECLARE SUB Game_Exit ()

''' @brief Toggles the display rate limit independently of the simulation clock.
DECLARE SUB Game_ToggleFrameRateLimit ()

''' @brief Presents the current image at the monitor refresh rate or without a software limit.
DECLARE SUB Game_PresentDisplay ()

''' @brief Discards elapsed time spent in a blocking pause or scene transition.
DECLARE SUB Game_RequestClockReset ()

''' @brief Requests a fade-in for the next fully rendered game or menu scene.
DECLARE SUB Game_RequestFadeIn ()
