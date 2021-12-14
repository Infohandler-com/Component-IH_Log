//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_DumpInternalObj ()
//
// DESCRIPTION
//   Dumps to the app log the internal config object.
//
// ----------------------------------------------------
// HISTORY
//   Created by: Dani Beaubien (12/13/2018)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Process number:C372(Worker_GetProcessName)=Current process:C322)
	
	C_OBJECT:C1216($configObj)
	$configObj:=LogConfig__GetConfigObj
	Log_INFO("Log Configuration Object = "+JSON Stringify:C1217($configObj; *))
	
Else 
	CALL WORKER:C1389(Worker_GetProcessName; Current method name:C684)
End if 
