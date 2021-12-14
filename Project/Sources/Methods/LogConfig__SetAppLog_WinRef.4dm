//%attributes = {"invisible":true,"preemptive":"capable"}
// LogConfig__SetAppLog_WinRef (winRef)
// LogConfig__SetAppLog_WinRef (longint)
// 
// DESCRIPTION
//   Pushes to the worker the winRef for the main appLog dialog.
//
C_LONGINT:C283($1; $logWindowRef)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$logWindowRef:=$1
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.loggingWindowRef#$logWindowRef)
		Use ($configObj)
			$configObj.loggingWindowRef:=$logWindowRef
		End use 
	End if 
End if 