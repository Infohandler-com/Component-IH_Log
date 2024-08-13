//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// Log_OpenDisplayWindow ()
// 
// DESCRIPTION
//   Opens the main log window.
//
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
// ----------------------------------------------------

If (Process number:C372("Log_AppLog")<1)
	var $proc_id : Integer
	$proc_id:=New process:C317("LogDisplay_OpenWindow"; 0\
		; "Log_AppLog")
	
	DELAY PROCESS:C323(Current process:C322; 30)  // delay 1/2 second to give the log window a chance to open
	
Else 
	CALL WORKER:C1389(1; "LogDisplay__BringToFront"; Process number:C372("Log_AppLog"))
End if 
