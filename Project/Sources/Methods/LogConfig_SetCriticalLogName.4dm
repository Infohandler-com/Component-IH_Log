//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetCriticalLogName (criticalErrorLogFileName)
// LogConfig_SetCriticalLogName (text)
// 
// DESCRIPTION
//   Sets the file name that is used for the critical error log.
//   Providing a blank name returns the file name back to default.
//
C_TEXT:C284($1; $criticalErrorLogFileName)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$criticalErrorLogFileName:=$1
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.filename_criticalErrorLog#$criticalErrorLogFileName)
		Use ($configObj)
			$configObj.filename_criticalErrorLog:=$criticalErrorLogFileName
		End use 
	End if 
	
End if 

