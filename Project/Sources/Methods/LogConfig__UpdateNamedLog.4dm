//%attributes = {"invisible":true,"preemptive":"capable"}
// LogConfig__UpdateNamedLog (logName, logFileName, customFolderPath, customDynamicFolderLabel)
// LogConfig__UpdateNamedLog (text, text, text, text) 
//
// DESCRIPTION
//   Adds a new named log object to log configuration object.
//   A non-blank LogName must be supplied.
//   The remaining params if blank, are set to defaults.
//
C_TEXT:C284($1; $logName)
C_TEXT:C284($2; $logFileName)
C_TEXT:C284($4; $customFolderPath)
C_TEXT:C284($5; $customDynamicFolderLabel)
// ----------------------------------------------------
// HISTORY
//   Created by: Dani Beaubien (02/03/2020)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=4))
	$logName:=$1
	$logFileName:=$2
	$customFolderPath:=$3
	$customDynamicFolderLabel:=$4
	
	If ($logFileName="")
		$logFileName:=$logName
	End if 
	If ($logFileName#"@ Log.txt")
		$logFileName:=$logFileName+" Log.txt"
	End if 
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	C_TEXT:C284($logTag)
	$logTag:="log_"+Generate digest:C1147(Lowercase:C14($logName); MD5 digest:K66:1)
	
	C_OBJECT:C1216($namedLogObj)
	$namedLogObj:=New shared object:C1526
	Use ($namedLogObj)
		$namedLogObj.name:=$logName
		$namedLogObj.fileName:=$logFileName
		$namedLogObj.customFolderPath:=$customFolderPath  // "" means use default
		$namedLogObj.customDynamicFolderLabel:=$customDynamicFolderLabel  // "" means use default
	End use 
	
	Use ($configObj.namedLogs)
		$configObj.namedLogs[$logTag]:=$namedLogObj
	End use 
End if 
