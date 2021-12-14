//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogNamed_AppendToFile (logName; text2Append{; cmd1{; cmd2}})
// LogNamed_AppendToFile (text; text{; text{; text}})
// 
// DESCRIPTION
//   Appends the provided text to the specified app log.
//   Special Cmds can be one of the following:
//   - noTimeStamp
//   - noProc#
//
C_TEXT:C284($1)
C_TEXT:C284($2)
C_TEXT:C284($3; $cmd1)  // special commands
C_TEXT:C284($4; $cmd2)  // special commands
C_TEXT:C284($5; $cmd3)  // special commands
// ----------------------------------------------------
// HISTORY
//   Created by: DB (05/03/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259>=2)) & (Asserted:C1132(Count parameters:C259<=5))
	If (Count parameters:C259>=3)
		$cmd1:=$3
	End if 
	If (Count parameters:C259>=4)
		$cmd2:=$4
	End if 
	If (Count parameters:C259>=5)
		$cmd2:=$5
	End if 
	
	Log__AppendToFile(""; $1; $2; ""; $cmd1; $cmd2; $cmd3)
End if 