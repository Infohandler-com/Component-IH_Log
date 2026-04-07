//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetUseDateTimeStamp (useDateTimeStamp)
// LogConfig_SetUseDateTimeStamp (boolean)
// 
// DESCRIPTION
//   If True, the log app messages will include a date/time stamp.
//
#DECLARE($useDateTimeStamp : Boolean)

If (Asserted:C1132(Count parameters:C259=1))
	
	var $configObj : Object
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.showDateTimeStamp#$useDateTimeStamp)
		Use ($configObj)
			$configObj.showDateTimeStamp:=$useDateTimeStamp
		End use 
	End if 
End if 