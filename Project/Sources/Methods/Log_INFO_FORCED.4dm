//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_INFO_FORCED (infoText2Append; component)
// 
// DESCRIPTION
//   Appends the supplied text as INFO information.
//   The information will always be sent to the log file
//   regardless of the logging level.
//
#DECLARE($message : Text; $component : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=1) && (Count parameters:C259<=2))

Log__AppendToFile("FORCED"; "AppLog"; $message; $component)