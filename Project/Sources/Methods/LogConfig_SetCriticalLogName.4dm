//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetCriticalLogName (criticalErrorLogFileName)
// LogConfig_SetCriticalLogName (text)
// 
// DESCRIPTION
//   Sets the file name that is used for the critical error log.
//   Providing a blank name returns the file name back to default.
//
#DECLARE($criticalErrorLogFileName : Text)

If (Asserted:C1132(Count parameters:C259=1))
	
	var $configObj : Object
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.filename_criticalErrorLog#$criticalErrorLogFileName)
		Use ($configObj)
			$configObj.filename_criticalErrorLog:=$criticalErrorLogFileName
		End use 
	End if 
	
End if 
