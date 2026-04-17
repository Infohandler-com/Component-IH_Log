//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetAppLogFolder (folderRootPath; {dynamicFolderPath})
// LogConfig_SetAppLogFolder (text{; text})
// 
// DESCRIPTION
//   Sets the folder that the logs files are saved to.
//   Passing an empty string will reset it back to default.
//
//   Templated names are supported. The dynamicFolderPath is 
//   passed through Date2String on output.
//
#DECLARE($folder_root_path : Text; $dynamic_folder_path : Text)
// ----------------------------------------------------
ASSERT:C1129((Asserted:C1132(Count parameters:C259>=1)) && (Asserted:C1132(Count parameters:C259<=2)))

If ($folder_root_path#("@"+Folder separator:K24:12))
	ASSERT:C1129($folder_root_path=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$folder_root_path:=$folder_root_path+Folder separator:K24:12
End if 

If ($dynamic_folder_path#("@"+Folder separator:K24:12)) && ($dynamic_folder_path#"")
	ASSERT:C1129($dynamic_folder_path=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$dynamic_folder_path+=Folder separator:K24:12
End if 

LogConfig__UpdateNamedLog("AppLog"; ""; $folder_root_path; $dynamic_folder_path)