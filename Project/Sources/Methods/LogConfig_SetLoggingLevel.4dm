//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetLoggingLevel (logType)
// LogConfig_SetLoggingLevel (text)
// 
// DESCRIPTION
//   Sets the logging level that will be used to determine
//   which lock messages will be saved to the log file.
//   Levels in increasing restrictions are: 
//     "INFO", "WARN", "ERR", "FORCED"/"DEBUG"/"DEV" and "CRITICALERR"
//
#DECLARE($logType : Text)

If (Asserted:C1132(Count parameters:C259=1))
	
	var $logLevel : Integer
	$logLevel:=STR_GetLogLevelFromLogType($logType)
	
	If (Asserted:C1132($logLevel>0; "unsupported log level"))
		var $configObj : Object
		$configObj:=LogConfig__GetConfigObj
		
		If ($configObj.loggingLevel#$logLevel)
			Use ($configObj)
				$configObj.loggingLevel:=$logLevel
			End use 
		End if 
	End if 
	
End if 