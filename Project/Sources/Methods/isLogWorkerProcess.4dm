//%attributes = {"invisible":true,"preemptive":"capable"}
// isLogWorkerProcess () : isLogWorker
// isLogWorkerProcess () : boolean
// 
// DESCRIPTION
//   Returns true if the current process is the log worker
//   process.
//
#DECLARE()->$is_log_worker : Boolean

If (Process number:C372(Worker_GetProcessName)=Current process:C322)
	$is_log_worker:=True:C214
Else 
	$is_log_worker:=False:C215
End if 
