//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogNamed_ShowLogOnDisk (logName)
// LogNamed_ShowLogOnDisk (text)
// 
// DESCRIPTION
//   Request the worker process do a Show On Disk of the
//   specified log file.
//
#DECLARE($vt_logName : Text)

If (Asserted:C1132(Count parameters:C259=1))
	CALL WORKER:C1389(Worker_GetProcessName; "Worker_ShowAppLogOnDisk"; $vt_logName)
End if 