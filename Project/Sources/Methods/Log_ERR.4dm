//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_ERR (errText2Append; component)
// 
// DESCRIPTION
//   Appends the supplied text as ERR information.
//
#DECLARE($message : Text; $component : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=1) && (Count parameters:C259<=2))

Log__AppendToFile("ERR"; "AppLog"; $message; $component)