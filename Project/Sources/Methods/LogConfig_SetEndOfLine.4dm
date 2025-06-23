//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetEndOfLine (end_of_line)
// 
// DESCRIPTION
//   Sets the end-of-line character(s) that the logs are
//   written as.
//   Use "native" to what ever is appropriate for the
//   platform that we are currently running on.
//
#DECLARE($eol_to_use : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)
ASSERT:C1129($eol_to_use#"")

var $configObj; $logDetailsObj : Object
$configObj:=LogConfig__GetConfigObj

If ($eol_to_use="native")
	If (Is macOS:C1572)
		$eol_to_use:="\r"  // what 4D prefers
	End if 
	If (Is Windows:C1573)
		$eol_to_use:="\r\n"
	End if 
End if 

If ($configObj.eol#$eol_to_use)
	Use ($configObj)
		$configObj.eol:=$eol_to_use
	End use 
End if 