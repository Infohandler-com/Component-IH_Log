//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_DEBUG (debugText2Append; component)
// Log_DEBUG (text; text)
// 
// DESCRIPTION
//   Appends the supplied text as DEBUG information.
//   The information will only output if the app is in
//   debug mode.
//
C_TEXT:C284($1)
C_TEXT:C284($2)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259>=1)) & (Asserted:C1132(Count parameters:C259<=2))
	If (Count parameters:C259=1)
		Log__AppendToFile("DEBUG"; "AppLog"; $1)
	Else 
		Log__AppendToFile("DEBUG"; "AppLog"; $1; $2)
	End if 
End if 