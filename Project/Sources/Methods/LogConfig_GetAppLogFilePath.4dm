//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_GetAppLogFilePath () : filePath
// LogConfig_GetAppLogFilePath () : txt
//
// DESCRIPTION
//   Returns the path to the AppLog log file.
//
//   NOTE: The file will not exist if nothing has
//   been written to the log yet.
//
C_TEXT:C284($0)
// ----------------------------------------------------
// HISTORY
//   Created by: Dani Beaubien (2020-02-12) - Task 6313
// ----------------------------------------------------

$0:=Worker__GetLogFilePathByName("AppLog"; Current date:C33)
