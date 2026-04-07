//%attributes = {"invisible":true,"preemptive":"capable"}
// STR_GetLogLevelFromLogType (logType) : logLevel
// STR_GetLogLevelFromLogType (text) : longint
// 
// DESCRIPTION
//   Converts the logType to a logLevel number.
//   -1 means undefined type.
//   Larger #s are higher levels.
//
#DECLARE($logType : Text)->$logLevel : Integer

If (Asserted:C1132(Count parameters:C259=1))
	
	Case of 
		: ($logType="")
			$logLevel:=1000
			
		: ($logType="INFO")
			$logLevel:=1
			
		: ($logType="WARN")
			$logLevel:=2
			
		: ($logType="ERR")
			$logLevel:=3
			
		: ($logType="FORCED") || ($logType="DEBUG") || ($logType="DEV")
			$logLevel:=99
			
		: ($logType="CRITICALERR")
			$logLevel:=100
			
		Else 
			$logLevel:=-1
	End case 
	
End if 
