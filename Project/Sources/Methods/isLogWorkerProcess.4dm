//%attributes = {"invisible":true,"preemptive":"capable"}
// isLogWorkerProcess () : isLogWorker
// isLogWorkerProcess () : boolean
// 
// DESCRIPTION
//   Returns true if the current process is the log worker
//   process.
//
C_BOOLEAN:C305($0)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
// ----------------------------------------------------

If (Process number:C372(Worker_GetProcessName)=Current process:C322)
	$0:=True:C214
Else 
	$0:=False:C215
End if 