//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay__BringToFront (processNo)
// LogDisplay__BringToFront (longint)
// 
// DESCRIPTION
//   NON THREAD SAFE method that brings the named process
//   to the front.
//
// Example:
//  CALL WORKER(1;"LogDisplay__BringToFront";Process number("Log_AppLog"))
//
#DECLARE($process_number : Integer)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

BRING TO FRONT:C326($process_number)