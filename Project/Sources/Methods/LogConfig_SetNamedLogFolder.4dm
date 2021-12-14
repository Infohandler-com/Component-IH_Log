//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetNamedLogFolder (logName; folderRootPath; {dynamicFolderPath})
// LogConfig_SetNamedLogFolder (text; text{; text})
// 
// DESCRIPTION
//   Sets the folder that the logs files are saved to.
//   Passing an empty string will reset it back to default.
//
//   Templated names are supported. The dynamicFolderPath is 
//   passed through Date2String on output.
//
C_TEXT:C284($1; $logName)
C_TEXT:C284($2; $folderRootPath)
C_TEXT:C284($3; $dynamicFolderPath)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/27/2017)
//   Mod by: Dani Beaubien (02/04/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259>=2)) & (Asserted:C1132(Count parameters:C259<=3))
	If (Asserted:C1132($1#"AppLog"))
		$logName:=$1
		$folderRootPath:=$2
		If (Count parameters:C259=3)
			$dynamicFolderPath:=$3
		End if 
		
		If ($folderRootPath#("@"+Folder separator:K24:12))
			ASSERT:C1129($folderRootPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
			$folderRootPath:=$folderRootPath+Folder separator:K24:12
		End if 
		
		If ($dynamicFolderPath#("@"+Folder separator:K24:12)) & ($dynamicFolderPath#"")
			ASSERT:C1129($dynamicFolderPath=("@"+Folder separator:K24:12); "Expecting a path that ends with the folder separator char. ADDED ONE.")
			$dynamicFolderPath:=$dynamicFolderPath+Folder separator:K24:12
		End if 
		
		C_OBJECT:C1216($namedObj)
		$namedObj:=LogConfig__GetNamedLog($logName)
		
		LogConfig__UpdateNamedLog($logName; $namedObj.fileName; $folderRootPath; $dynamicFolderPath)
	End if 
End if 