//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_Shutdown ()
// 
// DESCRIPTION
//   Shuts down the worker process.
// ----------------------------------------------------

If (isLogWorkerProcess)
	
	var $configObj : Object
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.loggingWindowRef#0)
		CALL FORM:C1391($configObj.loggingWindowRef; "LogDisplay__ForceCloseWindow")
	End if 
	
	Worker_FlushCache
	
	KILL WORKER:C1390(Current process:C322)
	
End if 