//%attributes = {"invisible":true,"preemptive":"capable"}
// LogConfig__UpdateNamedLog (logName, logFileName, customFolderPath, customDynamicFolderLabel)
//
// DESCRIPTION
//   Adds a new named log object to log configuration object.
//   A non-blank LogName must be supplied.
//   The remaining params if blank, are set to defaults.
//
#DECLARE($logName : Text\
; $logFileName : Text\
; $customFolderPath : Text\
; $customDynamicFolderLabel : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=4)

If ($logFileName="")
	$logFileName:=$logName
End if 
If ($logFileName#"@ Log.txt")
	$logFileName:=$logFileName+" Log.txt"
End if 

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

var $logTag : Text
$logTag:="log_"+Generate digest:C1147(Lowercase:C14($logName); MD5 digest:K66:1)

var $namedLogObj : Object
Use ($configObj.namedLogs)
	$configObj.namedLogs[$logTag]:=New shared object:C1526
	$namedLogObj:=$configObj.namedLogs[$logTag]
End use 

Use ($namedLogObj)
	$namedLogObj.name:=$logName
	$namedLogObj.fileName:=$logFileName
	$namedLogObj.customFolderPath:=$customFolderPath  // "" means use default
	$namedLogObj.customDynamicFolderLabel:=$customDynamicFolderLabel  // "" means use default
End use 
