'-----------------------------------------------------------------------------------------------------------------------
' Ini - Public INI read and write API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2022 Fellippe Heitor
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

''' @brief Reads a named setting from an INI file using case-insensitive section and key matching.
''' @param fileName INI file path. An empty string selects the previously loaded file.
''' @param sectionName Section name, optionally enclosed in brackets. An empty name selects the global section.
''' @param keyName Name of the setting to read.
''' @return The setting value as a string, or an empty string if the value is empty or unavailable.
DECLARE FUNCTION Ini_ReadSetting (fileName AS STRING, sectionName AS STRING, keyName AS STRING) AS STRING

''' @brief Creates or updates a setting in an INI file.
''' @param fileName INI file path. An empty string selects the previously loaded file.
''' @param sectionName Section name, optionally enclosed in brackets. An empty name selects the global section.
''' @param keyName Name of the setting to write.
''' @param settingValue Value to store as text.
DECLARE SUB Ini_WriteSetting (fileName AS STRING, sectionName AS STRING, keyName AS STRING, settingValue AS STRING)
