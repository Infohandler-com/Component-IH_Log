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
#DECLARE($folderRootPath : Text; $dynamicFolderPath : Text)

If (Asserted:C1132(Count parameters:C259>=1)) && (Asserted:C1132(Count parameters:C259<=2))
	
	If ($folderRootPath#("@"+Folder separator:K24:12))
		ASSERT:C1129($folderRootPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
		$folderRootPath:=$folderRootPath+Folder separator:K24:12
	End if 
	
	If ($dynamicFolderPath#("@"+Folder separator:K24:12)) && ($dynamicFolderPath#"")
		ASSERT:C1129($dynamicFolderPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
		$dynamicFolderPath+=Folder separator:K24:12
	End if 
	
	LogConfig__UpdateNamedLog("AppLog"; ""; $folderRootPath; $dynamicFolderPath)
End if 
