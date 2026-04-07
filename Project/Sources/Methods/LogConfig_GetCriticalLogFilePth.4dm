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
#DECLARE() : Text

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

return Worker__GetLogFilePathByName("AppLog"; Current date:C33; $configObj.filename_criticalErrorLog)
