//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetCriticalLogName (criticalErrorLogFileName)
// LogConfig_SetCriticalLogName (text)
// 
// DESCRIPTION
//   Sets the file name that is used for the critical error log.
//   Providing a blank name returns the file name back to default.
//
#DECLARE($critical_error_log_file_name : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $log_configuration : Object
$log_configuration:=LogConfig__GetConfigObj

If ($log_configuration.filename_criticalErrorLog#$critical_error_log_file_name)
	Use ($log_configuration)
		$log_configuration.filename_criticalErrorLog:=$critical_error_log_file_name
	End use 
End if 