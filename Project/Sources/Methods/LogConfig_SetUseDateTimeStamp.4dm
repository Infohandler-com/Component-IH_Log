//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetUseDateTimeStamp (useDateTimeStamp)
// LogConfig_SetUseDateTimeStamp (boolean)
// 
// DESCRIPTION
//   If True, the log app messages will include a date/time stamp.
//
C_BOOLEAN:C305($1; $useDateTimeStamp)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$useDateTimeStamp:=$1
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.showDateTimeStamp#$useDateTimeStamp)
		Use ($configObj)
			$configObj.showDateTimeStamp:=$useDateTimeStamp
		End use 
	End if 
End if 