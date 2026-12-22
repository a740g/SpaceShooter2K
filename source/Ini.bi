'-----------------------------------------------------------------------------------------------------------------------
' Ini - Public INI read and write API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2022 Fellippe Heitor
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

DECLARE FUNCTION Ini_ReadSetting (fileName AS STRING, sectionName AS STRING, keyName AS STRING) AS STRING
DECLARE SUB Ini_WriteSetting (fileName AS STRING, sectionName AS STRING, keyName AS STRING, settingValue AS STRING)
