//%attributes = {"invisible":true,"preemptive":"capable"}
// LogConfig__GetNamedLog (logName) : namedLogObj
//
// DESCRIPTION
//   Returns an named log object (not shared) for the
//   named log.
//
#DECLARE($logName : Text)->$namedLogObj : Object
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

var $logTag : Text
$logTag:="log_"+Generate digest:C1147(Lowercase:C14($logName); MD5 digest:K66:1)

If ($configObj.namedLogs[$logTag]#Null:C1517)
	$namedLogObj:=OB Copy:C1225($configObj.namedLogs[$logTag])
	
Else 
	$namedLogObj:=New object:C1471
	$namedLogObj.name:=$logName
	$namedLogObj.fileName:=$logName+" Log.txt"
	$namedLogObj.customFolderPath:=""  // "" means use default
	$namedLogObj.customDynamicFolderLabel:=""  // "" means use default
End if 
