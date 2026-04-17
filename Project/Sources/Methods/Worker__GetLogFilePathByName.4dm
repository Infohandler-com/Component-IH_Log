//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker__GetLogFilePathByName (logName; logDate{; criticalErrFile}) : logFilePath
// Worker__GetLogFilePathByName (text; date{; text}) : text
// 
// DESCRIPTION
//   Returns the path to the named log based on the
//   the passed date.
// ----------------------------------------------------
#DECLARE($log_name : Text; $date : Date; $critical_error_file_name : Text)->$log_file_path : Text
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259=2) || (Count parameters:C259=3))

var $log_configuration : Object
var $default_folder_path; $default_dynamic_folder_label : Text
$log_configuration:=LogConfig__GetConfigObj
$default_folder_path:=$log_configuration.namedLogs.default_folderPath
$default_dynamic_folder_label:=$log_configuration.namedLogs.default_dynamicFolderLabel

var $named_log_configuration : Object
$named_log_configuration:=LogConfig__GetNamedLog($log_name)
$log_file_path:=$named_log_configuration.customFolderPath

If ($log_file_path="")  // if blank, then use the default
	$log_file_path:=$default_folder_path
End if 

// Add the dynamic portion
Case of 
	: ($named_log_configuration.customDynamicFolderLabel#"")
		$log_file_path:=$log_file_path+Date2String($date; $named_log_configuration.customDynamicFolderLabel)
		
	: ($default_dynamic_folder_label#"")
		$log_file_path:=$log_file_path+Date2String($date; $default_dynamic_folder_label)
		
	Else 
		// do nothing
End case 

// Add the file name for the log
If ($critical_error_file_name="")
	$log_file_path:=$log_file_path+$named_log_configuration.fileName
Else 
	$log_file_path:=$log_file_path+$critical_error_file_name
End if 