//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogNamed_ShowLogOnDisk (logName)
// LogNamed_ShowLogOnDisk (text)
// 
// DESCRIPTION
//   Request the worker process do a Show On Disk of the
//   specified log file.
//
C_TEXT:C284($1; $vt_logName)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$vt_logName:=$1
	
	CALL WORKER:C1389(Worker_GetProcessName; "Worker_ShowAppLogOnDisk"; $vt_logName)
End if 