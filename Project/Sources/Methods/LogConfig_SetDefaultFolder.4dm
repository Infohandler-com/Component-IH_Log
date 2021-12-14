//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetDefaultFolder (folderRootPath; {dynamicFolderPath})
// LogConfig_SetDefaultFolder (text; text)
// 
// DESCRIPTION
//   Sets the default folder where logs files are stored.
//   Passing an empty string will reset it back to default.
//
//   Templated names are supported. The dynamicFolderPath is 
//   passed through Date2String on output.
//
C_TEXT:C284($1; $folderRootPath)
C_TEXT:C284($2; $dynamicFolderPath)  // OPTIONAL
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259>=1)) & (Asserted:C1132(Count parameters:C259<=2))
	$folderRootPath:=$1
	If (Count parameters:C259=2)
		$dynamicFolderPath:=$2
	End if 
	
	If ($folderRootPath#("@"+Folder separator:K24:12))
		ASSERT:C1129($folderRootPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
		$folderRootPath:=$folderRootPath+Folder separator:K24:12
	End if 
	
	If ($dynamicFolderPath#("@"+Folder separator:K24:12)) & ($dynamicFolderPath#"")
		ASSERT:C1129($dynamicFolderPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
		$dynamicFolderPath:=$dynamicFolderPath+Folder separator:K24:12
	End if 
	
	
	C_OBJECT:C1216($configObj; $logDetailsObj)
	$configObj:=LogConfig__GetConfigObj
	$logDetailsObj:=$configObj.namedLogs
	
	Use ($logDetailsObj)
		If ($folderRootPath="")
			$logDetailsObj.default_folderPath:=Defaults_GetLogFolder  // default for all logs
		Else 
			$logDetailsObj.default_folderPath:=$folderRootPath
		End if 
		
		$logDetailsObj.default_dynamicFolderLabel:=$dynamicFolderPath
	End use 
	
End if 