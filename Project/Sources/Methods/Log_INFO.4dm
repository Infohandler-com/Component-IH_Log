//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_INFO (infoText2Append; component)
// 
// DESCRIPTION
//   Appends the supplied text as INFO information.
//
#DECLARE($message : Text; $component : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=1) && (Count parameters:C259<=2))

Log__AppendToFile("INFO"; "AppLog"; $message; $component)
