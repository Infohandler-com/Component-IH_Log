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
C_TEXT:C284($1; $logName)
C_TEXT:C284($0; $logPath)
// ----------------------------------------------------
// HISTORY
//   Created by: Dani Beaubien (2020-02-12) - Task 6313
// ----------------------------------------------------

$logPath:=""
If (Asserted:C1132(Count parameters:C259=1))
	$logName:=$1
	
	$logPath:=Worker__GetLogFilePathByName($logName; Current date:C33)
End if 
$0:=$logPath