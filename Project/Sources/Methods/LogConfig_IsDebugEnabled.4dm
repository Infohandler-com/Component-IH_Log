//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_IsDebugEnabled () : isEnabled 
// 
#DECLARE()->$is_debug_enabled : Boolean
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=0)

var $log_config : Object
$log_config:=LogConfig__GetConfigObj

$is_debug_enabled:=$log_config.enableDebugMode