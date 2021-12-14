//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_Shutdown ()
// 
// DESCRIPTION
//   Shuts down the worker process.
//
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/28/2017)
//   Mod: DB (05/21/2017) - Added cache flush
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (isLogWorkerProcess)
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	
	If ($configObj.loggingWindowRef#0)
		CALL FORM:C1391($configObj.loggingWindowRef; "LogDisplay__ForceCloseWindow")
	End if 
	
	Worker_FlushCache
	
	KILL WORKER:C1390(Current process:C322)
	
End if 