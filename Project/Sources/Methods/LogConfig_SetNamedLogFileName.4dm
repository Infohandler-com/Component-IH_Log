//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetNamedLogFileName (logName; logFileName)
// LogConfig_SetNamedLogFileName (text; text)
// 
// DESCRIPTION
//   Sets the file name that is used for the named log.
//   Providing a blank name returns the file name back to default.
//
//   Templated names are supported. The file name is passed through
//   Date2String on output.
//
#DECLARE($log_name : Text; $log_file_name : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259=2) && ($log_name#"AppLog"))

var $named_log_configuration : Object
$named_log_configuration:=LogConfig__GetNamedLog($log_name)

LogConfig__UpdateNamedLog($log_name; $log_file_name; $named_log_configuration.customFolderPath; $named_log_configuration.customDynamicFolderLabel)