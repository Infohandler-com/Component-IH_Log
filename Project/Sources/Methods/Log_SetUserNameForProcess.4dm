//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_SetUserNameForProcess (userNameForProcess)
// Log_SetUserNameForProcess (text)
// 
// DESCRIPTION
//   Sets the user name that will appear at the beginning
//   of each logged line.
//
C_TEXT:C284($1; WP_UserNameForProcess)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (08/12/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	WP_UserNameForProcess:=$1
End if 
