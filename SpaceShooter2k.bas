'-----------------------------------------------------------------------------------------------------------------------
' SPACE SHOOTER 2000!
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$IF VERSION < 4.8.1 THEN
    $ERROR 'This requires the latest version of QB64-PE from https://github.com/QB64-Phoenix-Edition/QB64pe/releases/latest'
$END IF

$VERSIONINFO:ProductName='Space Shooter 2000'
$VERSIONINFO:CompanyName='Samuel Gomes'
$VERSIONINFO:LegalCopyright='Conversion / port copyright (c) 2025 Samuel Gomes'
$VERSIONINFO:LegalTrademarks='All trademarks are property of their respective owners'
$VERSIONINFO:Web='https://github.com/a740g'
$VERSIONINFO:Comments='https://github.com/a740g'
$VERSIONINFO:InternalName='SpaceShooter2k'
$VERSIONINFO:OriginalFilename='SpaceShooter2k.exe'
$VERSIONINFO:FileDescription='Space Shooter 2000 executable'
$VERSIONINFO:FILEVERSION#=2,1,6,0
$VERSIONINFO:PRODUCTVERSION#=2,1,6,0
$EXEICON:'./SpaceShooter2k.ico'
$ASSERTS
$UNSTABLE:TYPEFIELDS

OPTION _EXPLICIT
OPTION BASE 1
'$STATIC

$RESIZE:SMOOTH

$COLOR:32

'$INCLUDE:'source/Time.bi'
'$INCLUDE:'source/Math.bi'
'$INCLUDE:'source/Graphics.bi'
'$INCLUDE:'source/Ini.bi'
'$INCLUDE:'source/Config.bi'
'$INCLUDE:'source/Audio.bi'
'$INCLUDE:'source/Assets.bi'
'$INCLUDE:'source/World.bi'
'$INCLUDE:'source/Level.bi'
'$INCLUDE:'source/Effects.bi'
'$INCLUDE:'source/Player.bi'
'$INCLUDE:'source/Weapon.bi'
'$INCLUDE:'source/Collision.bi'
'$INCLUDE:'source/Menu.bi'
'$INCLUDE:'source/Input.bi'
'$INCLUDE:'source/Game.bi'

Game_Run
END 1

'$INCLUDE:'source/Time.bm'
'$INCLUDE:'source/Math.bm'
'$INCLUDE:'source/Graphics.bm'
'$INCLUDE:'source/Ini.bm'
'$INCLUDE:'source/Config.bm'
'$INCLUDE:'source/Audio.bm'
'$INCLUDE:'source/Assets.bm'
'$INCLUDE:'source/World.bm'
'$INCLUDE:'source/Level.bm'
'$INCLUDE:'source/Effects.bm'
'$INCLUDE:'source/Player.bm'
'$INCLUDE:'source/Weapon.bm'
'$INCLUDE:'source/Collision.bm'
'$INCLUDE:'source/Menu.bm'
'$INCLUDE:'source/Input.bm'
'$INCLUDE:'source/Game.bm'
