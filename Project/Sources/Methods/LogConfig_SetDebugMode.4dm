//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetDebugMode (enableDebugMode) 
// 
// DESCRIPTION
//   When debug mode is turned on then any "DEBUG" log
//   message will be outputed to the main application log file.
//
#DECLARE($enableDebugMode : Boolean)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

If ($configObj.enableDebugMode#$enableDebugMode)
	Use ($configObj)
		$configObj.enableDebugMode:=$enableDebugMode
	End use 
End if 