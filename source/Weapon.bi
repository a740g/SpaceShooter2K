'-----------------------------------------------------------------------------------------------------------------------
' Weapon - Public projectiles and weapon API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST WEAPON_LASER_2_WIDTH& = 8& 'Width of the stage 2 laser fire
CONST WEAPON_LASER_2_HEIGHT& = 8& 'Height of the stage 2 laser fire
CONST WEAPON_MISSILE_SIZE& = 4& 'The width and height of the missile
CONST WEAPON_LASER_1_POOL_SIZE& = 15&
CONST WEAPON_LASER_2_POOL_SIZE& = 7&
CONST WEAPON_GUIDED_MISSILE_DAMAGE~%% = 10~%%

TYPE Weapon_Projectile
    x AS SINGLE 'X position of the weapon
    y AS SINGLE 'Y position of the weapon
    velocityX AS SINGLE 'The X velocity of the weapon
    velocityY AS SINGLE 'The Y velocity of the weapon
    damage AS _UNSIGNED _BYTE 'How many points of damage this weapon does
    isStillColliding AS _BYTE 'Flag that is set when the weapon has entered a target, and is still within it
    pixelWidth AS LONG 'Width of the weapon beam in pixels
    pixelHeight AS LONG 'Height of the weapon beam in pixels
    isActive AS _BYTE 'Set to true if the weapon exists on screen
    targetIndex AS _UNSIGNED _BYTE 'For guided weapons, sets the enemy target index
    hasTarget AS _BYTE 'Flag that is set once a target has been selected for the guided weapon
END TYPE

TYPE Weapon_ProjectilePool
    laser1Shots(0 TO WEAPON_LASER_1_POOL_SIZE - 1) AS Weapon_Projectile
    laser2RightShots(0 TO WEAPON_LASER_2_POOL_SIZE - 1) AS Weapon_Projectile
    laser2LeftShots(0 TO WEAPON_LASER_2_POOL_SIZE - 1) AS Weapon_Projectile
    laser3Shots(0 TO 2) AS Weapon_Projectile
    guidedMissiles(0 TO 2) AS Weapon_Projectile
END TYPE

DIM Weapon_Projectiles AS Weapon_ProjectilePool

''' @brief Initializes laser projectile dimensions and clears the laser pools.
DECLARE SUB Weapon_Initialize ()

''' @brief Spawns projectiles for the player's current weapon level when the firing interval allows.
DECLARE SUB Weapon_Fire ()

''' @brief Moves and queues active projectiles, including the guided missile targeting logic.
DECLARE SUB Weapon_Update ()

''' @brief Consumes one stored bomb and starts its flash if no bomb is active.
DECLARE SUB Weapon_FireBomb ()

''' @brief Stores a collected bomb or schedules an extra bomb for automatic detonation.
DECLARE SUB Weapon_CollectBomb ()

''' @brief Draws the current white or red bomb flash over the completed gameplay frame.
DECLARE SUB Weapon_DrawBombFlash ()

''' @brief Records the current bomb flash and advances the animation, applying damage at peak brightness.
DECLARE SUB Weapon_AdvanceBomb ()

''' @brief Cancels the active bomb flash and pending automatic detonations.
DECLARE SUB Weapon_CancelBomb ()
