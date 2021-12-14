//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker__GetLogFilePathByName (logName; logDate{; criticalErrFile}) : logFilePath
// Worker__GetLogFilePathByName (text; date{; text}) : text
// 
// DESCRIPTION
//   Returns the path to the named log based on the
//   the passed date.
//
C_TEXT:C284($1; $logName)
C_DATE:C307($2; $vd_date)
C_TEXT:C284($3; $vt_criticalErrFileName)  // OPTIONAL
C_TEXT:C284($0; $logFilePath)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (05/03/2017)
//   Mod by: Dani Beaubien (02/04/2020) - Updated to use log config object
// ----------------------------------------------------

$logFilePath:=""
If (Asserted:C1132((Count parameters:C259=2) | (Count parameters:C259=3)))
	$logName:=$1
	$vd_date:=$2
	If (Count parameters:C259=3)
		$vt_criticalErrFileName:=$3
	End if 
	
	C_OBJECT:C1216($configObj)
	C_TEXT:C284($defaultFolderPath; $defaultDynamicFolderLabel)
	$configObj:=LogConfig__GetConfigObj
	$defaultFolderPath:=$configObj.namedLogs.default_folderPath
	$defaultDynamicFolderLabel:=$configObj.namedLogs.default_dynamicFolderLabel
	
	C_OBJECT:C1216($namedLogObj)
	$namedLogObj:=LogConfig__GetNamedLog($logName)
	$logFilePath:=$namedLogObj.customFolderPath
	
	If ($logFilePath="")  // if blank, then use the default
		$logFilePath:=$defaultFolderPath
	End if 
	
	// Add the dynamic portion
	Case of 
		: ($namedLogObj.customDynamicFolderLabel#"")
			$logFilePath:=$logFilePath+Date2String($vd_date; $namedLogObj.customDynamicFolderLabel)
			
		: ($defaultDynamicFolderLabel#"")
			$logFilePath:=$logFilePath+Date2String($vd_date; $defaultDynamicFolderLabel)
			
		Else 
			// do nothing
	End case 
	
	// Add the file name for the log
	If ($vt_criticalErrFileName="")
		$logFilePath:=$logFilePath+$namedLogObj.fileName
	Else 
		$logFilePath:=$logFilePath+$vt_criticalErrFileName
	End if 
	
End if 
$0:=$logFilePath