//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_DEV (debugText2Append; component)
// 
// DESCRIPTION
//   Appends the supplied text as DEV information.
//   The information will only output if the host app is
//   running uncompiled.
//
#DECLARE($message : Text; $component : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=1) && (Count parameters:C259<=2))

Log__AppendToFile("DEV"; "AppLog"; $message; $component)