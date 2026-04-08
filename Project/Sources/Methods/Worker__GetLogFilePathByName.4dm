//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker__GetLogFilePathByName (logName; logDate{; criticalErrFile}) : logFilePath
// Worker__GetLogFilePathByName (text; date{; text}) : text
// 
// DESCRIPTION
//   Returns the path to the named log based on the
//   the passed date.
//
#DECLARE($logName : Text; $vd_date : Date; $vt_criticalErrFileName : Text)->$logFilePath : Text

If (Asserted:C1132((Count parameters:C259=2) || (Count parameters:C259=3)))
	var $configObj : Object
	var $defaultFolderPath; $defaultDynamicFolderLabel : Text
	$configObj:=LogConfig__GetConfigObj
	$defaultFolderPath:=$configObj.namedLogs.default_folderPath
	$defaultDynamicFolderLabel:=$configObj.namedLogs.default_dynamicFolderLabel
	
	var $namedLogObj : Object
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
