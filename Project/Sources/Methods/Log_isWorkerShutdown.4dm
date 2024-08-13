//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_isWorkerShutdown () : isShutdown
// 
// DESCRIPTION
//   Returns true if the logging working process is
//   is currently not running
//
#DECLARE()->$isShutdown : Boolean
// ----------------------------------------------------

$isShutdown:=(Process number:C372(Worker_GetProcessName)<1)
