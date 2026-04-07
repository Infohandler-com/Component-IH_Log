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
#DECLARE($logName : Text)->$logPath : Text

If (Asserted:C1132(Count parameters:C259=1))
	$logPath:=Worker__GetLogFilePathByName($logName; Current date:C33)
End if 
