//%attributes = {"invisible":true,"preemptive":"capable"}
// Log__AppendToFile (logType; logName; text2Append{; component})
// 
// DESCRIPTION
//   Appends the provided text to the specified app log.
//
#DECLARE($log_type : Text\
; $log_name : Text\
; $message : Text\
; $optional_component : Text\
; $optional_cmd1 : Text\
; $optional_cmd2 : Text\
; $optional_cmd3 : Text)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=3) & (Count parameters:C259<=7))
ASSERT:C1129(STR_IsOneOf($log_type; ""; "INFO"; "WARN"; "FORCED"; "ERR"; "CRITICALERR"; "DEBUG"; "DEV"))

If ($optional_component#"")
	$message+=" ("+$optional_component+")"
End if 

var WP_UserNameForProcess : Text
If (WP_UserNameForProcess#"") & (Not:C34(STR_IsOneOf("noTimeStamp"; $optional_cmd1; $optional_cmd2; $optional_cmd3)))
	$message:="["+WP_UserNameForProcess+"] "+$message
End if 

CALL WORKER:C1389(Worker_GetProcessName; Formula:C1597(Worker_AppendToFile).source\
; $log_name\
; Current date:C33; Current time:C178; Current process:C322\
; $log_type; $message; $optional_cmd1; $optional_cmd2; $optional_cmd3)
