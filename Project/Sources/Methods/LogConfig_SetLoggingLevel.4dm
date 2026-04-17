//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetLoggingLevel (logType)
// LogConfig_SetLoggingLevel (text)
// 
// DESCRIPTION
//   Sets the logging level that will be used to determine
//   which lock messages will be saved to the log file.
//   Levels in increasing restrictions are: 
//     "INFO", "WARN", "ERR", "FORCED"/"DEBUG"/"DEV" and "CRITICALERR"
//
#DECLARE($log_type : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $log_level : Integer
$log_level:=STR_GetLogLevelFromLogType($log_type)

ASSERT:C1129($log_level>0; "unsupported log level")

var $log_configuration : Object
$log_configuration:=LogConfig__GetConfigObj

If ($log_configuration.loggingLevel#$log_level)
	Use ($log_configuration)
		$log_configuration.loggingLevel:=$log_level
	End use 
End if 