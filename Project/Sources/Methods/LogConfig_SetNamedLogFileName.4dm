//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetNamedLogFileName (logName; logFileName)
// LogConfig_SetNamedLogFileName (text; text)
// 
// DESCRIPTION
//   Sets the file name that is used for the named log.
//   Providing a blank name returns the file name back to default.
//
//   Templated names are supported. The file name is passed through
//   Date2String on output.
//
#DECLARE($logName : Text; $logFileName : Text)

If (Asserted:C1132(Count parameters:C259=2))
	
	If (Asserted:C1132($logName#"AppLog"))
		var $namedObj : Object
		$namedObj:=LogConfig__GetNamedLog($logName)
		
		LogConfig__UpdateNamedLog($logName; $logFileName; $namedObj.customFolderPath; $namedObj.customDynamicFolderLabel)
	End if 
End if 

