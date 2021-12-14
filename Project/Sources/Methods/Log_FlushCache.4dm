//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_FlushCache ()
// 
// DESCRIPTION
//   Forces any cached log items to be written to disk.
//
If (True:C214)
	// ----------------------------------------------------
	// HISTORY
	//   Created by: DB (05/26/2017)
	// ----------------------------------------------------
End if 

CALL WORKER:C1389(Worker_GetProcessName; "Worker_FlushCache")
