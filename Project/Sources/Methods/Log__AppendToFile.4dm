//%attributes = {"invisible":true,"preemptive":"capable"}
// Log__AppendToFile (logType; logName; text2Append{; component})
// Log__AppendToFile (text; text; text{; text})
// 
// DESCRIPTION
//   Appends the provided text to the specified app log.
//
C_TEXT:C284($1; $vt_logType)
C_TEXT:C284($2; $vt_logName)
C_TEXT:C284($3; $vt_msg)
C_TEXT:C284($4)  // OPTIONAL
C_TEXT:C284($5; $cmd1)  // special commands
C_TEXT:C284($6; $cmd2)  // special commands
C_TEXT:C284($6; $cmd3)  // special commands
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259>=3)) & (Asserted:C1132(Count parameters:C259<=7))
	$vt_logType:=$1
	$vt_logName:=$2
	Case of 
		: (Count parameters:C259=3)
			$vt_msg:=$3
			$cmd1:=""
			$cmd2:=""
			$cmd3:=""
			
		: (Count parameters:C259=4)
			$vt_msg:=$3+" ("+$4+")"
			$cmd1:=""
			$cmd2:=""
			$cmd3:=""
			
		Else 
			If ($4="")
				$vt_msg:=$3
			Else 
				$vt_msg:=$3+" ("+$4+")"
			End if 
			$cmd1:=$5
			If (Count parameters:C259>=6)
				$cmd2:=$6
			End if 
			If (Count parameters:C259>=7)
				$cmd3:=$7
			End if 
			
	End case 
	
	C_TEXT:C284(WP_UserNameForProcess)
	If (WP_UserNameForProcess#"") & (Not:C34(STR_IsOneOf("noTimeStamp"; $cmd1; $cmd2; $cmd3)))
		$vt_msg:="["+WP_UserNameForProcess+"] "+$vt_msg
	End if 
	
	If (Asserted:C1132(STR_IsOneOf($vt_logType; ""; "INFO"; "WARN"; "FORCED"; "ERR"; "CRITICALERR"; "DEBUG"; "DEV")))
		CALL WORKER:C1389(Worker_GetProcessName; "Worker_AppendToFile"; $vt_logName; Current date:C33; Current time:C178; Current process:C322; $vt_logType; $vt_msg; $cmd1; $cmd2; $cmd3)
	End if 
End if 