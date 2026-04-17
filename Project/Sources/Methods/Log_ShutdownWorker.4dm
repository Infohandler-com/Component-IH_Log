//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_ShutdownWorker ()
// 
// DESCRIPTION
//   Sends a message to the logging process to shutdown.
//   Should only be used when the host DB is wanting to 
//   quit. THe "Log_isWorkerShutdown" method can be used
//   to test when the working process has closed.
//
// ----------------------------------------------------

CALL WORKER:C1389(Worker_GetProcessName; "Worker_Shutdown")