'-----------------------------------------------------------------------------------------------------------------------
' Player - Public player state and update API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST PLAYER_SHIP_WIDTH& = 35& 'Width of the players ship
CONST PLAYER_SHIP_HEIGHT& = 60& 'Height of the players ship
CONST PLAYER_MAX_X_VELOCITY! = 3! ' Maximum horizontal velocity
CONST PLAYER_ACCELERATION! = 0.7! 'Rate at which the velocity changes
CONST PLAYER_MAX_SHIELDS& = 100& ' Maximum shield value
CONST PLAYER_MAX_BOMBS& = 4& ' Maximum number of bombs
CONST PLAYER_STARTING_LIVES~%% = 3~%% ' Number lives we start with
CONST PLAYER_SPAWN_X! = 300!
CONST PLAYER_SPAWN_Y! = 300!
CONST PLAYER_DIAGONAL_WEAPON_LEVEL~%% = 2~%%
CONST PLAYER_MAX_WEAPON_LEVEL~%% = 3~%%
CONST PLAYER_INVULNERABILITY_DURATION_MS&& = 15000&&
CONST PLAYER_SHIELD_PROTECTION_DURATION_MS&& = 15000&&
CONST PLAYER_WEAPON_PROTECTION_DURATION_MS&& = 15000&&
CONST PLAYER_PROTECTION_WARNING_MS&& = 3000&&

TYPE Player
    weaponLevel AS _UNSIGNED _BYTE 'Determines how many levels of power-ups the player has
    invulnerableUntil AS _INTEGER64 'Monotonic expiration time in milliseconds, or zero when inactive
    shieldProtectedUntil AS _INTEGER64
    weaponProtectedUntil AS _INTEGER64
    x AS SINGLE 'X of the ship
    y AS SINGLE 'Y of the ship
    velocityX AS SINGLE 'X velocity of the ship
    velocityY AS SINGLE 'Y velocity of the ship
    bombCount AS LONG 'the number of super bombs the player has
    isAlarmActive AS _BYTE 'Determines if the alarm sound is being played so it can be turned off temporarily when the game is paused
    isBombActive AS _BYTE 'Whether a bomb animation is in progress
    lives AS _UNSIGNED _BYTE
    shields AS LONG
    score AS LONG
END TYPE

DIM Player_State AS Player

''' @brief Resets the extra-life score threshold and notification for a new run.
DECLARE SUB Player_Initialize ()

''' @brief Awards an extra life when the score passes its threshold and updates the notification timer.
DECLARE SUB Player_UpdateExtraLife ()

''' @brief Draws the active extra-life notification.
DECLARE SUB Player_DrawExtraLife ()

''' @brief Updates ship movement, constrains its position and queues the current weapon-tier form.
DECLARE SUB Player_UpdateShip ()

''' @brief Expires elapsed protection deadlines and plays a single power-down cue when effects expire.
''' @param currentTime Current monotonic time in milliseconds.
DECLARE SUB Player_ExpireProtections (currentTime AS _INTEGER64)

''' @brief Clears all protection deadlines, invulnerability animation state and looping sound.
DECLARE SUB Player_ClearProtections ()

''' @brief Expires elapsed effects and suspends the invulnerability sound before pausing gameplay.
''' @param currentTime Monotonic time at the start of the pause in milliseconds.
DECLARE SUB Player_PauseProtections (currentTime AS _INTEGER64)

''' @brief Restores the remaining protection durations and resumes the invulnerability sound after a pause.
''' @param pauseDuration Elapsed pause time in milliseconds.
''' @note Call after Player_PauseProtections, with elapsed time measured from the same pause start.
DECLARE SUB Player_ResumeProtections (pauseDuration AS _INTEGER64)

''' @brief Updates invulnerability flashing and sound and queues the current animation frame.
''' @param currentTime Current monotonic time in milliseconds.
DECLARE SUB Player_UpdateInvulnerability (currentTime AS _INTEGER64)

''' @brief Applies a hostile hit, respecting independent shield and weapon protections and invulnerability.
''' @param shieldDamage Number of shield points the hit would remove.
''' @param currentTime Current monotonic time in milliseconds.
DECLARE SUB Player_ApplyHit (shieldDamage AS LONG, currentTime AS _INTEGER64)

''' @brief Updates the low-shield alarm and handles ship destruction, life loss and game-over transitions.
''' @return _TRUE if a life-loss or game-over sequence consumed the current frame, otherwise _FALSE.
DECLARE FUNCTION Player_UpdateShields () AS _BYTE
