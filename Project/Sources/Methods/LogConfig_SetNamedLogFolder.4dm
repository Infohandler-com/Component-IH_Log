//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetNamedLogFolder (logName; folderRootPath; {dynamicFolderPath})
// 
// DESCRIPTION
//   Sets the folder that the logs files are saved to.
//   Passing an empty string will reset it back to default.
//
//   Templated names are supported. The dynamicFolderPath is 
//   passed through Date2String on output.
//
#DECLARE($log_name : Text; $folder_root_path : Text; $dynamic_folder_path_opt : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=2) && (Count parameters:C259<=3))
ASSERT:C1129($log_name#"AppLog"; "Wrong function. Use 'LogConfig_SetDefaultFolder' method instead.")

If ($folder_root_path#("@"+Folder separator:K24:12))
	ASSERT:C1129($folder_root_path=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$folder_root_path+=Folder separator:K24:12
End if 

If ($dynamic_folder_path_opt#("@"+Folder separator:K24:12)) && ($dynamic_folder_path_opt#"")
	ASSERT:C1129($dynamic_folder_path_opt=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$dynamic_folder_path_opt+=Folder separator:K24:12
End if 

var $named_log_configuration : Object
$named_log_configuration:=LogConfig__GetNamedLog($log_name)

LogConfig__UpdateNamedLog($log_name; $named_log_configuration.fileName\
; $folder_root_path; $dynamic_folder_path_opt)