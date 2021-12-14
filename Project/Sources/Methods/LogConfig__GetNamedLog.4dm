//%attributes = {"invisible":true,"preemptive":"capable"}
// LogConfig__GetNamedLog (logName) : namedLogObj
// LogConfig__GetNamedLog (text) : object
//
// DESCRIPTION
//   Returns an named log object (not shared) for the
//   named log.
//
C_TEXT:C284($1; $logName)
C_OBJECT:C1216($0; $namedLogObj)
// ----------------------------------------------------
// HISTORY
//   Created by: Dani Beaubien (02/04/2020)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$logName:=$1
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	C_TEXT:C284($logTag)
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
	
End if 
$0:=$namedLogObj
