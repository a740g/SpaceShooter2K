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

TYPE Player
    weaponLevel AS _UNSIGNED _BYTE 'Determines how many levels of power-ups the player has
    isInvulnerable AS _BYTE 'Determines whether or not the player is invulnerable
    invulnerableUntil AS _INTEGER64 'Used to keep track of the amount of time the player has left when invulnerable
    x AS SINGLE 'X of the ship
    y AS SINGLE 'Y of the ship
    velocityX AS SINGLE 'X velocity of the ship
    velocityY AS SINGLE 'Y velocity of the ship
    bombCount AS LONG 'the number of super bombs the player has
    isAlarmActive AS _BYTE 'Determines if the alarm sound is being played so it can be turned off temporarily when the game is paused
    isBombActive AS _BYTE 'Toggles whether the ship is currently firing a missile
    lives AS _UNSIGNED _BYTE
    shields AS LONG
    score AS LONG
END TYPE

DIM Player_State AS Player

''' @brief Initializes the score threshold for the next extra life.
DECLARE SUB Player_Initialize ()

''' @brief Awards an extra life when the score passes its threshold and displays the notification.
DECLARE SUB Player_UpdateExtraLife ()

''' @brief Updates ship movement, constrains its position and draws the current weapon-tier form.
DECLARE SUB Player_UpdateShip ()

''' @brief Updates the player's invulnerability effect, expiration warning and associated sound.
DECLARE SUB Player_UpdateInvulnerability ()

''' @brief Updates the low-shield alarm and handles ship destruction, life loss and game-over transitions.
DECLARE SUB Player_UpdateShields ()
