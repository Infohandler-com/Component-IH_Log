//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetMaxLinesToCache (numLinesToCache)
// LogConfig_SetMaxLinesToCache (longint)
// 
// DESCRIPTION
//   Set the number of lines that the log component will
//   cache in memory before writing to disk.
//   A value of 0 will force the logs to write immediately.
//   The value must be between 0 and 5000.
//
#DECLARE($number_of_lines_to_cache : Integer)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

If ($number_of_lines_to_cache>=0) && ($number_of_lines_to_cache<=5000)
	
	var $log_configuration : Object
	$log_configuration:=LogConfig__GetConfigObj
	
	If ($log_configuration.numberOfLogsToCacheBeforeFlush#$number_of_lines_to_cache)
		Use ($log_configuration)
			$log_configuration.numberOfLogsToCacheBeforeFlush:=$number_of_lines_to_cache
		End use 
	End if 
	
End if 