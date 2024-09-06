//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetDefaultFolder (folderRootPath; {dynamicFolderPath})
// 
// DESCRIPTION
//   Sets the default folder where logs files are stored.
//   Passing an empty string will reset it back to default.
//
//   Templated names are supported. The dynamicFolderPath is 
//   passed through Date2String on output.
//
#DECLARE($folderRootPath : Text; $optional_dynamicFolderPath : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=1) & (Count parameters:C259<=2))

If ($folderRootPath#("@"+Folder separator:K24:12))
	ASSERT:C1129($folderRootPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$folderRootPath:=$folderRootPath+Folder separator:K24:12
End if 

If ($optional_dynamicFolderPath#("@"+Folder separator:K24:12)) & ($optional_dynamicFolderPath#"")
	ASSERT:C1129($optional_dynamicFolderPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
	$optional_dynamicFolderPath:=$optional_dynamicFolderPath+Folder separator:K24:12
End if 


var $configObj; $logDetailsObj : Object
$configObj:=LogConfig__GetConfigObj
$logDetailsObj:=$configObj.namedLogs

Use ($logDetailsObj)
	If ($folderRootPath="")
		$logDetailsObj.default_folderPath:=Defaults_GetLogFolder  // default for all logs
	Else 
		$logDetailsObj.default_folderPath:=$folderRootPath
	End if 
	
	$logDetailsObj.default_dynamicFolderLabel:=$optional_dynamicFolderPath
End use 