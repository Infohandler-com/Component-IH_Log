//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_SetUserNameForProcess (userNameForProcess)
// Log_SetUserNameForProcess (text)
// 
// DESCRIPTION
//   Sets the user name that will appear at the beginning
//   of each logged line.
//
#DECLARE($WP_UserNameForProcess : Text)
var WP_UserNameForProcess : Text

If (Asserted:C1132(Count parameters:C259=1))
	WP_UserNameForProcess:=$WP_UserNameForProcess
End if 
