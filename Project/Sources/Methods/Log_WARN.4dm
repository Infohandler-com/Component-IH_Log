//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_WARN (warnText2Append; component)
// Log_WARN (text; text)
// 
// DESCRIPTION
//   Appends the supplied text as WARN information.
//
C_TEXT:C284($1)
C_TEXT:C284($2)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259>=1)) & (Asserted:C1132(Count parameters:C259<=2))
	If (Count parameters:C259=1)
		Log__AppendToFile("WARN"; "AppLog"; $1)
	Else 
		Log__AppendToFile("WARN"; "AppLog"; $1; $2)
	End if 
End if 