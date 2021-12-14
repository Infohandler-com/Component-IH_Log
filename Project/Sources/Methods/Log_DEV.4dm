//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_DEV (debugText2Append; component)
// Log_DEV (text; text)
// 
// DESCRIPTION
//   Appends the supplied text as DEV information.
//   The information will only output if the host app is
//   running uncompiled.
//
C_TEXT:C284($1)
C_TEXT:C284($2)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259>=1)) & (Asserted:C1132(Count parameters:C259<=2))
	If (Not:C34(Is compiled mode:C492(*)))
		If (Count parameters:C259=1)
			Log__AppendToFile("DEV"; "AppLog"; $1)
		Else 
			Log__AppendToFile("DEV"; "AppLog"; $1; $2)
		End if 
	End if 
End if 