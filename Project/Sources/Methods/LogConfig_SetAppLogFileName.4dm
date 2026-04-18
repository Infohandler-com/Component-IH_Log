//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetAppLogFileName (applicationLogFileName)
// LogConfig_SetAppLogFileName (text)
// 
// DESCRIPTION
//   Sets the file name that is used for the main application log.
//   Providing a blank name returns the file name back to default.
//
//   Templated names are supported. The file name is passed through
//   Date2String on output.
//
#DECLARE($application_log_file_name : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $named_log_obj : Object
$named_log_obj:=LogConfig__GetNamedLog("AppLog")

LogConfig__UpdateNamedLog("AppLog"; $application_log_file_name; $named_log_obj.customFolderPath; $named_log_obj.customDynamicFolderLabel)