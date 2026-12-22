'-----------------------------------------------------------------------------------------------------------------------
' Assets - Public game image resources
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

'$INCLUDE:'Level.bi'
'$INCLUDE:'World.bi'

CONST ASSETS_TRANSPARENT_COLOR~& = _RGB32(208, 2, 178) ' transparent color used in all GIF images assets
CONST ASSETS_SPRITE_COLUMNS& = 4& ' Columns in the animated sprite sheets

TYPE Assets_ImageHandles
    ship AS LONG
    shipTransform1 AS LONG
    shipTransform2 AS LONG
    laser1 AS LONG
    laser2Right AS LONG
    laser2Left AS LONG
    laser3 AS LONG
    guidedMissile AS LONG
    enemyFire AS LONG
    powerUp AS LONG
    title AS LONG
    hit AS LONG
    backgrounds(0 TO LEVEL_COUNT - 1) AS LONG
    enemies(0 TO WORLD_ENEMY_TEMPLATE_COUNT - 1) AS LONG
    explosions(0 TO 1) AS LONG
    obstacles(0 TO WORLD_OBSTACLE_TEMPLATE_COUNT - 1) AS LONG
    bomb AS LONG
    invulnerability AS LONG
END TYPE

DIM Assets_Images AS Assets_ImageHandles

''' @brief Displays the splash screen and loads shared game sprite images.
DECLARE SUB Assets_Load ()

''' @brief Frees all loaded game images and resets their handles.
DECLARE SUB Assets_Unload ()
