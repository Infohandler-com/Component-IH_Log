//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetDebugMode (enableDebugMode) 
// 
// DESCRIPTION
//   When debug mode is turned on then any "DEBUG" log
//   message will be outputed to the main application log file.
//
#DECLARE($enable_debug_mode : Boolean)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $log_configuration : Object
$log_configuration:=LogConfig__GetConfigObj

If ($log_configuration.enableDebugMode#$enable_debug_mode)
	Use ($log_configuration)
		$log_configuration.enableDebugMode:=$enable_debug_mode
	End use 
End if 