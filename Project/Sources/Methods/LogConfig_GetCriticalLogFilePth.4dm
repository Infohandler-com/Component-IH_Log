//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_GetCriticalLogFilePth () : filePath
// LogConfig_GetCriticalLogFilePth () : txt
//
// DESCRIPTION
//   Returns the path to the AppLog critical error log file.
//
//   NOTE: The file will not exist if nothing has
//   been written to the log yet.
//
C_TEXT:C284($0)
// ----------------------------------------------------
// HISTORY
//   Created by: Dani Beaubien (2020-02-12) - Task 6313
// ----------------------------------------------------

C_OBJECT:C1216($configObj)
$configObj:=LogConfig__GetConfigObj

$0:=Worker__GetLogFilePathByName("AppLog"; Current date:C33; $configObj.filename_criticalErrorLog)
