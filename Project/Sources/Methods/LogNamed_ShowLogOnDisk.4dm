//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogNamed_ShowLogOnDisk (logName)
// LogNamed_ShowLogOnDisk (text)
// 
// DESCRIPTION
//   Request the worker process do a Show On Disk of the
//   specified log file.
//
#DECLARE($log_name : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

CALL WORKER:C1389(Worker_GetProcessName; "Worker_ShowAppLogOnDisk"; $log_name)