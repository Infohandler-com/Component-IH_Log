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
#DECLARE() : Text
// ----------------------------------------------------

return Worker__GetLogFilePathByName("AppLog"; Current date:C33)