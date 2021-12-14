//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetUseProcessNumber (useProcessNumber)
// LogConfig_SetUseProcessNumber (boolean)
// 
// DESCRIPTION
//   If True, the log app messages will include the process number.
//
C_BOOLEAN:C305($1; $useProcessNumber)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$useProcessNumber:=$1
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.showProcessNumber#$useProcessNumber)
		Use ($configObj)
			$configObj.showProcessNumber:=$useProcessNumber
		End use 
	End if 
	
End if 