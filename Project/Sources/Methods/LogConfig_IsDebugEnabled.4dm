//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_IsDebugEnabled () : isEnabled 
// 
#DECLARE()->$isEnabled : Boolean
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=0)

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

$isEnabled:=$configObj.enableDebugMode