//%attributes = {"preemptive":"capable"}
//ALERT(Command name(999))
Log_OpenDisplayWindow
Log_INFO("Test 1")
Log_INFO("Test 2")
Log_INFO("Test 1")
Log_INFO("Test 2"; "component")
Log_ERR_CRITICAL("Test 3")
LogNamed_AppendToFile("custom named test"; "This is a test")
LogConfig_IsDebugEnabled

C_OBJECT:C1216($namedObj)
$namedObj:=LogConfig__GetNamedLog("AppLog")
$namedObj:=LogConfig__GetNamedLog("Test1")

LogConfig_SetMaxLinesToCache(0)

Log_INFO("Test 1")
Log_INFO("Test 2")
Log_ERR_CRITICAL("Test 3")

Log_DumpInternalObj

//Log_FlushCache 
//Log_ShowLogOnDisk 

Log_INFO("PATH to App Log file: "+LogConfig_GetAppLogFilePath)
Log_INFO("PATH to App Log Critical log file: "+LogConfig_GetCriticalLogFilePth)
Log_INFO("PATH to Test log file: "+LogConfig_GetNamedLogFilePath("Test"))
Log_INFO("PATH to Test1 log file: "+LogConfig_GetNamedLogFilePath("Test1"))
Log_INFO("PATH to TEST1 log file: "+LogConfig_GetNamedLogFilePath("TEST1"))

//ABORT
//ABORT
Log_OpenDisplayWindow

// Set a defaul that is not inside the component dbase folder
C_TEXT:C284($vt_rootFolder)
$vt_rootFolder:=Folder_ParentName(Structure file:C489)
If ($vt_rootFolder=("@.4dbase"+Folder separator:K24:12))
	$vt_rootFolder:=Folder_ParentName($vt_rootFolder)
End if 
$vt_rootFolder:=$vt_rootFolder+"IH_Log logs"+Folder separator:K24:12
LogConfig_SetDefaultFolder($vt_rootFolder; "yyyy-mm-dd"+Folder separator:K24:12)

LogConfig_SetNamedLogFileName("test1"; "yyyy-mm-dd Test1 Log.txt")
//LogConfig_SetNamedLogFolder ("test1";$vt_rootFolder;"yyyy-mm"+Folder separator)
LogConfig_SetNamedLogFolder("test2"; $vt_rootFolder; "yyyy-mm (test2)"+Folder separator:K24:12)
LogConfig_SetNamedLogFileName("test2"; "yyyy-mm-dd Test2 Log.txt")
LogNamed_AppendToFile("test1"; "Some Message for test #1")
LogNamed_AppendToFile("test2"; "Some Message for test #2")

LogNamed_AppendToFile("test3"; "Some Message for test #3"; "noTimeStamp"; "noProc#")
LogNamed_AppendToFile("test3"; "Some Message for test #3 - 2nd one"; "noTimeStamp"; "noProc#")
//LogNamed_ShowLogOnDisk ("test2")
//Log_ShowLogOnDisk 

LogNamed_AppendToFile("test2"; "Some Message #2 for test #2; no TS/Proc#"; "noTimeStamp"; "noProc#")
LogNamed_AppendToFile("test2"; "Some Message #3 for test #2; no TS/Proc#"; "noProc#"; "noTimeStamp")
LogNamed_AppendToFile("test2"; "Some Message #3 for test #2; no TS"; "noTimeStamp")
LogNamed_AppendToFile("test2"; "Some Message #3 for test #2; no Proc#"; "noProc#")

//LogNamed_ShowLogOnDisk 
//LogNamed_INFO

C_LONGINT:C283($vs)
$vs:=Milliseconds:C459
LogConfig_SetUseDateTimeStamp(True:C214)
LogConfig_SetUseProcessNumber(True:C214)
LogConfig_SetAppLogFolder(Folder_ParentName(Folder_ParentName(Structure file:C489))+"IH_Log Tests"+Folder separator:K24:12; "yyyy-mm"+Folder separator:K24:12)
LogConfig_SetAppLogFileName("yyyy-mm-dd EEM Log.txt")
LogConfig_SetCriticalLogName("EEM Log - ERRORS.txt")

//Log_INFO ("some test text1";"component1")
//Log_WARN ("some test text2")
//Log_INFO ("some test text3")

Log_OpenDisplayWindow

//Logging_isInDebugMode

Log_DEV("test")

Log_DEBUG("Line 1")
LogConfig_SetDebugMode(True:C214)
Log_DEBUG("Line 2")
LogConfig_SetDebugMode(False:C215)
Log_DEBUG("Line 3")

Log_ERR("-----------------------------")
LogConfig_SetLoggingLevel("INFO")
Log_INFO("some test text4")
Log_INFO_FORCED("some test text4")
Log_WARN("some test text4")

//For ($i;1;20)
//Log_INFO ("**** LOOP "+String($i))
//DELAY PROCESS(Current process;120)
//End for 
//Log_INFO ("some test text4")
//Log_WARN ("some test text5")
//Log_ERR ("some error test text6")
//Log_ERR_CRITICAL ("some critical error test text6")

//  //LogConfig_SetLoggingLevel ("INFO")
//Log_INFO ("some test text6")

//Log_ShutdownWorker 

//$count:=1
//$vs1:=Milliseconds
//Repeat 
//$count:=$count+1
//Until (Log_isWorkerShutdown )
//$ve:=Milliseconds
//ALERT("time: "+String($ve-$vs)+"ms\r"+"time after: "+String($ve-$vs1)+"ms")
