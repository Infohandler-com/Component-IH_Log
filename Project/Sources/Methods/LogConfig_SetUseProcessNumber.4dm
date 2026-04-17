//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetUseProcessNumber (useProcessNumber)
// LogConfig_SetUseProcessNumber (boolean)
// 
// DESCRIPTION
//   If True, the log app messages will include the process number.
//
#DECLARE($use_process_number : Boolean)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $log_configuration : Object
$log_configuration:=LogConfig__GetConfigObj

If ($log_configuration.showProcessNumber#$use_process_number)
	Use ($log_configuration)
		$log_configuration.showProcessNumber:=$use_process_number
	End use 
End if 