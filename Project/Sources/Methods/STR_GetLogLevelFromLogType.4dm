//%attributes = {"invisible":true,"preemptive":"capable"}
// STR_GetLogLevelFromLogType (logType) : logLevel
// STR_GetLogLevelFromLogType (text) : longint
// 
// DESCRIPTION
//   Converts the logType to a logLevel number.
//   -1 means undefined type.
//   Larger #s are higher levels.
//
#DECLARE($log_type : Text)->$log_level : Integer
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

Case of 
	: ($log_type="")
		$log_level:=1000
		
	: ($log_type="INFO")
		$log_level:=1
		
	: ($log_type="WARN")
		$log_level:=2
		
	: ($log_type="ERR")
		$log_level:=3
		
	: ($log_type="FORCED") || ($log_type="DEBUG") || ($log_type="DEV")
		$log_level:=99
		
	: ($log_type="CRITICALERR")
		$log_level:=100
		
	Else 
		$log_level:=-1
End case 