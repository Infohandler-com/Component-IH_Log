//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_FlushCache ()
// 
// DESCRIPTION
//   Forces any cached log items to be written to disk.
//
// ----------------------------------------------------

CALL WORKER:C1389(Worker_GetProcessName; "Worker_FlushCache")
