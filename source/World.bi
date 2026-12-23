'-----------------------------------------------------------------------------------------------------------------------
' World - Public world entities and background API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

'$INCLUDE:'Level.bi'

CONST WORLD_ENEMY_FIRE_WIDTH& = 5& ' Width of enemy fire frame
CONST WORLD_ENEMY_FIRE_HEIGHT& = 5& ' Height of enemy fire frame
CONST WORLD_MAX_OBSTACLE_INDEX& = 150& 'The maximum number of second-layer objects that can appear
CONST WORLD_MAX_ENEMY_INDEX& = 100& 'How many enemies can appear on the screen at one time
CONST WORLD_ENEMY_TEMPLATE_COUNT& = 14&
CONST WORLD_OBSTACLE_TEMPLATE_COUNT& = 41&
CONST WORLD_FIRST_STATIC_OBSTACLE_INDEX& = 31&
CONST WORLD_DESTROYED_OBSTACLE_INDEX& = WORLD_OBSTACLE_TEMPLATE_COUNT - 1&
CONST WORLD_ENEMY_FIRE_DAMAGE& = 5&
CONST WORLD_STAR_MIN_CHANNEL& = 192&
CONST WORLD_STAR_MAX_CHANNEL& = _UBYTE_MAX

TYPE World_Entity
    fileName AS STRING 'Name of the file
    x AS SINGLE 'X position of the B.G. object
    y AS SINGLE 'Y position of the B.G. object
    velocityX AS SINGLE 'X velocity of the enemy ship
    speed AS SINGLE 'The speed the object scrolls
    chaseMode AS _UNSIGNED _BYTE 'Flag that is set to CHASEOFF, CHASESLOW, or CHASEFAST. If the flag isn't CHASEOFF, then it sets whether or not the enemy "follows" the players movement, and if the chase rate is fast or slow
    isActive AS _BYTE 'Determines if the object exists
    hasDestroyedSprite AS _BYTE 'Toggles whether or not this object has a bitmap that will be displayed when it is destroyed
    destroyedSpriteIndex AS LONG 'Index of picture to display when this object has been destroyed
    explosionType AS _UNSIGNED _BYTE 'The index of which explosion gets played back when this enemy is destroyed
    hitCount AS _UNSIGNED _BYTE 'Number of times this enemy has been hit
    hitsToDestroy AS _UNSIGNED _BYTE 'Max number of hits when enemy dies
    collisionDamage AS _UNSIGNED _BYTE 'If the player collides with this enemy, the amount of damage it does
    score AS LONG 'The score added to the player when this is destroyed
    spriteIndex AS _UNSIGNED LONG ' Index of the sprite in the image collection
    frame AS _UNSIGNED _BYTE 'The current frame number
    lastFrame AS _UNSIGNED _BYTE 'The number of frames the bitmap contains/How many frames the bitmap should exist
    frameDelay AS _UNSIGNED _BYTE 'Used to delay the incrementing of frames to slow down frame animation, if needed
    frameDelayCount AS _UNSIGNED _BYTE 'Used to store the current frame delay number count
    pixelWidth AS LONG 'the width of one frame
    pixelHeight AS LONG 'the height of one frame
    canFire AS _BYTE 'Does this object fire a weapon?
    fireType AS _UNSIGNED _BYTE 'The style of fire the object uses (targeted or non-targeted)
    hasActiveFire AS _BYTE 'Has this enemy fired its' weapon
    isInvulnerable AS _BYTE 'Can this object be hit with weapon fire?
    fireX AS SINGLE 'X position of the weapon fire
    fireY AS SINGLE 'Y position of the weapon fire
    fireFrame AS _UNSIGNED _BYTE 'Frame of the weapon fire
    fireFrameCount AS _UNSIGNED _BYTE 'Used to indicate when it is time to change the animation frame of the enemy fire
    targetX AS SINGLE 'X vector of the weapon fire direction
    targetY AS SINGLE 'Y vector of the weapon fire direction
END TYPE

TYPE World_BackgroundTemplate
    fileName AS STRING 'Path to the bitmap of the background object
    pixelWidth AS LONG 'Width of the B.G. object
    pixelHeight AS LONG 'Height of the B.G. object
END TYPE

TYPE World_BackgroundState
    templates(0 TO LEVEL_COUNT - 1) AS World_BackgroundTemplate
    isActive AS _BYTE
    x AS SINGLE
    y AS SINGLE
    templateIndex AS LONG
END TYPE

TYPE World_StateData
    enemies(0 TO WORLD_MAX_ENEMY_INDEX) AS World_Entity
    obstacles(0 TO WORLD_MAX_OBSTACLE_INDEX) AS World_Entity
    enemyTemplates(0 TO WORLD_ENEMY_TEMPLATE_COUNT - 1) AS World_Entity
    obstacleTemplates(0 TO WORLD_OBSTACLE_TEMPLATE_COUNT - 1) AS World_Entity
    background AS World_BackgroundState
END TYPE

DIM World_State AS World_StateData

''' @brief Initializes the star field, entity templates and background descriptions.
DECLARE SUB World_Initialize ()

''' @brief Clears all active enemy ships, obstacles and their projectiles.
DECLARE SUB World_ClearEntities ()

''' @brief Moves and draws active stars and occasionally spawns replacement stars.
DECLARE SUB World_UpdateStars ()

''' @brief Scrolls and draws the active background image.
DECLARE SUB World_UpdateBackground ()

''' @brief Updates and draws active obstacles and their hostile projectiles.
DECLARE SUB World_UpdateObstacles ()

''' @brief Updates enemies and hostile projectile movement and rendering.
DECLARE SUB World_UpdateEnemies ()
