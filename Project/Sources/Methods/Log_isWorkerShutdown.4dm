//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_isWorkerShutdown () : isShutdown
// Log_isWorkerShutdown () : boolean
// 
// DESCRIPTION
//   Returns true if the logging working process is
//   is currently not running
//
C_BOOLEAN:C305($0)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
// ----------------------------------------------------

C_LONGINT:C283($vl_processNumber)
$vl_processNumber:=Process number:C372(Worker_GetProcessName)

If ($vl_processNumber<1)
	$0:=True:C214
Else 
	$0:=False:C215
End if 
