//%attributes = {"invisible":true,"preemptive":"capable"}
// LogConfig__SetAppLog_WinRef (winRef)
// LogConfig__SetAppLog_WinRef (longint)
// 
// DESCRIPTION
//   Pushes to the worker the winRef for the main appLog dialog.
//
#DECLARE($logWindowRef : Integer)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

If ($configObj.loggingWindowRef#$logWindowRef)
	Use ($configObj)
		$configObj.loggingWindowRef:=$logWindowRef
	End use 
End if 
