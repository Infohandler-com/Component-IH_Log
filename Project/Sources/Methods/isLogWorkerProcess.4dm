//%attributes = {"invisible":true,"preemptive":"capable"}
// isLogWorkerProcess () : isLogWorker
// isLogWorkerProcess () : boolean
// 
// DESCRIPTION
//   Returns true if the current process is the log worker
//   process.
//
#DECLARE()->$is_log_worker : Boolean
// ----------------------------------------------------

$is_log_worker:=(Process number:C372(Worker_GetProcessName)=Current process:C322)