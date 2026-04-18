//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogNamed_AppendToFile (logName; text2Append{; cmd1{; cmd2}})
// LogNamed_AppendToFile (text; text{; text{; text}})
// 
// DESCRIPTION
//   Appends the provided text to the specified app log.
//   Special Cmds can be one of the following:
//   - noTimeStamp
//   - noProc#
//
#DECLARE($log_name : Text; $text_to_append : Text; $cmd1 : Text; $cmd2 : Text; $cmd3 : Text)
// ----------------------------------------------------
ASSERT:C1129((Count parameters:C259>=2) && (Count parameters:C259<=5))

Log__AppendToFile(""; $log_name; $text_to_append; ""; $cmd1; $cmd2; $cmd3)