//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_ShowLogOnDisk (parm1; parm2; ...) : result
// Log_ShowLogOnDisk (parm1; parm2; ...) : result
// 
// DESCRIPTION
//   Request the worker process do a Show On Disk of the
//   main app log file.
//
// ----------------------------------------------------

CALL WORKER:C1389(Worker_GetProcessName; "Worker_ShowAppLogOnDisk"; "AppLog")