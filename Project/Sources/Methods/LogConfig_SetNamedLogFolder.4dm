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
#DECLARE($logName : Text; $folderRootPath : Text; $optional_dynamicFolderPath : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=2) & (Count parameters:C259<=3))
ASSERT:C1129($logName#"AppLog"; "Wrong function. Use 'LogConfig_SetDefaultFolder' method instead.")

If ($folderRootPath#("@"+Folder separator:K24:12))
	ASSERT:C1129($folderRootPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$folderRootPath:=$folderRootPath+Folder separator:K24:12
End if 

If ($optional_dynamicFolderPath#("@"+Folder separator:K24:12)) & ($optional_dynamicFolderPath#"")
	ASSERT:C1129($optional_dynamicFolderPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$optional_dynamicFolderPath:=$optional_dynamicFolderPath+Folder separator:K24:12
End if 

var $namedObjConfig : Object
$namedObjConfig:=LogConfig__GetNamedLog($logName)

LogConfig__UpdateNamedLog($logName; $namedObjConfig.fileName\
; $folderRootPath; $optional_dynamicFolderPath)