//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_DEBUG (debugText2Append; component)
// 
// DESCRIPTION
//   Appends the supplied text as DEBUG information.
//   The information will only output if the app is in
//   debug mode.
//
#DECLARE($message : Text; $component : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=1) && (Count parameters:C259<=2))

Log__AppendToFile("DEBUG"; "_DEBUG"; $message; $component)