//%attributes = {"invisible":true,"preemptive":"capable"}
// Defaults_GetLogFolder () : defaultLogFolder
// Defaults_GetLogFolder () : text
// 
// DESCRIPTION
//   Returns the default folder that the logs will be placed in.
//   The default is 4D's "Log" folder.
//
#DECLARE()->$defaultLogFolder : Text

If (Application type:C494#4D Remote mode:K5:5)
	$defaultLogFolder:=File_GetFolderName(Get 4D folder:C485(Current resources folder:K5:16; *))
Else 
	$defaultLogFolder:=File_GetFolderName(Application file:C491)
End if 
$defaultLogFolder:=$defaultLogFolder+"Logs"+Folder separator:K24:12
