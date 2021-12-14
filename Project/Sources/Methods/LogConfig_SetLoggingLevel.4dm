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
C_TEXT:C284($1; $logType)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$logType:=$1
	
	C_LONGINT:C283($logLevel)
	$logLevel:=STR_GetLogLevelFromLogType($logType)
	
	If (Asserted:C1132($logLevel>0; "unsupported log level"))
		C_OBJECT:C1216($configObj)
		$configObj:=LogConfig__GetConfigObj
		
		If ($configObj.loggingLevel#$logLevel)
			Use ($configObj)
				$configObj.loggingLevel:=$logLevel
			End use 
		End if 
	End if 
	
End if 