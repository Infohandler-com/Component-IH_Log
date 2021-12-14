//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetDebugMode (enableDebugMode) 
// LogConfig_SetDebugMode (boolean) 
// 
// DESCRIPTION
//   When debug mode is turned on then any "DEBUG" log
//   message will be outputed to the main application log file.
//
C_BOOLEAN:C305($1; $enableDebugMode)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (05/01/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$enableDebugMode:=$1
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.enableDebugMode#$enableDebugMode)
		Use ($configObj)
			$configObj.enableDebugMode:=$enableDebugMode
		End use 
	End if 
	
End if 
