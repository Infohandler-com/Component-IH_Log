//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_ShowAppLogOnDisk () 
// 
// DESCRIPTION
//   Request the worker process do a Show On Disk of the
//   main app log file.
// ----------------------------------------------------
#DECLARE($vt_logName : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

Worker_Init
Worker_FlushCache  // force the disk write

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

If ($configObj.loggingWindowRef#0)
	CALL FORM:C1391($configObj.loggingWindowRef; "File_ShowFileOnDisk"; Worker__GetLogFilePathByName($vt_logName; Current date:C33))
End if 