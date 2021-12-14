//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetAppLogFileName (applicationLogFileName)
// LogConfig_SetAppLogFileName (text)
// 
// DESCRIPTION
//   Sets the file name that is used for the main application log.
//   Providing a blank name returns the file name back to default.
//
//   Templated names are supported. The file name is passed through
//   Date2String on output.
//
C_TEXT:C284($1; $applicationLogFileName)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$applicationLogFileName:=$1
	
	C_OBJECT:C1216($namedLogObj)
	$namedLogObj:=LogConfig__GetNamedLog("AppLog")
	
	LogConfig__UpdateNamedLog("AppLog"; $applicationLogFileName; $namedLogObj.customFolderPath; $namedLogObj.customDynamicFolderLabel)
End if 

