//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_GetNamedLogFilePath (logName) : filePath
// LogConfig_GetNamedLogFilePath (text) : text
//
// DESCRIPTION
//   Returns the path to the AppLog log file.
//
//   NOTE: The file will not exist if nothing has
//   been written to the log yet.
//
#DECLARE($log_name : Text)->$log_path : Text
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

$log_path:=Worker__GetLogFilePathByName($log_name; Current date:C33)