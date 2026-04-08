//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetUseProcessNumber (useProcessNumber)
// LogConfig_SetUseProcessNumber (boolean)
// 
// DESCRIPTION
//   If True, the log app messages will include the process number.
//
#DECLARE($useProcessNumber : Boolean)

If (Asserted:C1132(Count parameters:C259=1))
	
	var $configObj : Object
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.showProcessNumber#$useProcessNumber)
		Use ($configObj)
			$configObj.showProcessNumber:=$useProcessNumber
		End use 
	End if 
	
End if 