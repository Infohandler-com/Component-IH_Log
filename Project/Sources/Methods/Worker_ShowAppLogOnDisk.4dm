//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_ShowAppLogOnDisk () 
// 
// DESCRIPTION
//   Request the worker process do a Show On Disk of the
//   main app log file.
//
C_TEXT:C284($1; $vt_logName)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

ASSERT:C1129(Count parameters:C259=1)
$vt_logName:=$1

Worker_Init
Worker_FlushCache  // force the disk write

C_OBJECT:C1216($configObj)
$configObj:=LogConfig__GetConfigObj

If ($configObj.loggingWindowRef#0)
	CALL FORM:C1391($configObj.loggingWindowRef; "File_ShowFileOnDisk"; Worker__GetLogFilePathByName($vt_logName; Current date:C33))
End if 
