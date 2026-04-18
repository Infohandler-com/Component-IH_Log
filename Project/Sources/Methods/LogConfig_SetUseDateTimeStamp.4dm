//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetUseDateTimeStamp (useDateTimeStamp)
// LogConfig_SetUseDateTimeStamp (boolean)
// 
// DESCRIPTION
//   If True, the log app messages will include a date/time stamp.
//
#DECLARE($use_date_time_stamp : Boolean)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $log_configuration : Object
$log_configuration:=LogConfig__GetConfigObj

If ($log_configuration.showDateTimeStamp#$use_date_time_stamp)
	Use ($log_configuration)
		$log_configuration.showDateTimeStamp:=$use_date_time_stamp
	End use 
End if 