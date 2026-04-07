//%attributes = {"invisible":true,"shared":true,"preemptive":"incapable"}
// IHLog__UnitTests ($action)
// Comprehensive unit tests for core IH_Log component facets.

#DECLARE($action : Text)

If (Count parameters:C259=0)
	UnitTest_Setup_IHLog
	return 
End if 

var $configObj : Object
var $namedObj : Object
var $separator : Text
var $folder : Text
var $path : Text
var $yearTxt : Text
var $eolNative : Text
var $result_text : Text

$separator:=Folder separator:K24:12

Case of 
	: ($action="RunTests")
		UnitTest_RunTest("Config Defaults")
		UnitTest_RunTest("Log Level Mapping")
		UnitTest_RunTest("String IsOneOf")
		UnitTest_RunTest("Date Formatting")
		UnitTest_RunTest("Timestamp Formatting")
		UnitTest_RunTest("Debug Mode Toggle")
		UnitTest_RunTest("Set Logging Level")
		UnitTest_RunTest("Set Max Cache Lines")
		UnitTest_RunTest("Timestamp And Process Flags")
		UnitTest_RunTest("Set End Of Line")
		UnitTest_RunTest("Named Log Defaults")
		UnitTest_RunTest("Named Log Update")
		UnitTest_RunTest("AppLog File Name Setter")
		UnitTest_RunTest("Named File Path Generation")
		UnitTest_RunTest("Path Helpers")
		UnitTest_RunTest("Array Helpers")
		UnitTest_RunTest("Build Number Roundtrip")
		UnitTest_RunTest("Platform Helpers")
		UnitTest_RunTest("Worker Process Name")
		
	: ($action="Setup")
		// NOP
		
	: ($action="TearDown")
		// NOP
		
	: ($action="Config Defaults")
		$configObj:=LogConfig__GetConfigObj
		UnitTest_Assert($configObj#Null:C1517; "Expected non-null config object")
		UnitTest_Assert($configObj.loggingLevel=0; "Expected default logging level of 0")
		UnitTest_Assert($configObj.namedLogs.default_folderPath#""; "Expected a default log folder")
		UnitTest_Assert($configObj.eol#""; "Expected non-blank default end-of-line value")
		
	: ($action="Log Level Mapping")
		UnitTest_Assert(STR_GetLogLevelFromLogType("INFO")=1; "INFO should map to level 1")
		UnitTest_Assert(STR_GetLogLevelFromLogType("WARN")=2; "WARN should map to level 2")
		UnitTest_Assert(STR_GetLogLevelFromLogType("ERR")=3; "ERR should map to level 3")
		UnitTest_Assert(STR_GetLogLevelFromLogType("DEBUG")=99; "DEBUG should map to level 99")
		UnitTest_Assert(STR_GetLogLevelFromLogType("CRITICALERR")=100; "CRITICALERR should map to level 100")
		UnitTest_Assert(STR_GetLogLevelFromLogType("BADTYPE")=-1; "Unsupported type should map to -1")
		
	: ($action="String IsOneOf")
		UnitTest_Assert(STR_IsOneOf("A"; "B"; "A"; "C"); "Expected value to be found in list")
		UnitTest_Assert(Not:C34(STR_IsOneOf("Z"; "B"; "A"; "C")); "Expected value to be absent from list")
		
	: ($action="Date Formatting")
		$result_text:=Date2String(!2026-04-07!; "")
		UnitTest_Assert($result_text="04/07/2026"; "Default date format should be mm/dd/yyyy")
		$result_text:=Date2String(!2026-04-07!; "Month d1, yyyy")
		UnitTest_Assert($result_text="April 7, 2026"; "Custom Month/day/year format should render correctly")
		UnitTest_Assert(Date2String(!00-00-00!; "mm/dd/yyyy")=""; "Zero date should return blank")
		
	: ($action="Timestamp Formatting")
		$result_text:=STR_GenerateTimeStampString(!2026-04-07!; ?14:30:45?)
		UnitTest_Assert($result_text="04/07/2026 14:30:45"; "Timestamp format should be mm/dd/yyyy hh:mm:ss")
		
	: ($action="Debug Mode Toggle")
		LogConfig_SetDebugMode(True:C214)
		UnitTest_Assert(LogConfig_IsDebugEnabled; "Debug mode should be enabled")
		LogConfig_SetDebugMode(False:C215)
		UnitTest_Assert(Not:C34(LogConfig_IsDebugEnabled); "Debug mode should be disabled")
		
	: ($action="Set Logging Level")
		LogConfig_SetLoggingLevel("WARN")
		$configObj:=LogConfig__GetConfigObj
		UnitTest_Assert($configObj.loggingLevel=2; "Expected logging level to be set to WARN (2)")
		
	: ($action="Set Max Cache Lines")
		LogConfig_SetMaxLinesToCache(25)
		$configObj:=LogConfig__GetConfigObj
		UnitTest_Assert($configObj.numberOfLogsToCacheBeforeFlush=25; "Expected cache size to update")
		LogConfig_SetMaxLinesToCache(-1)
		UnitTest_Assert($configObj.numberOfLogsToCacheBeforeFlush=25; "Invalid negative value should be ignored")
		LogConfig_SetMaxLinesToCache(6000)
		UnitTest_Assert($configObj.numberOfLogsToCacheBeforeFlush=25; "Value above max should be ignored")
		
	: ($action="Timestamp And Process Flags")
		LogConfig_SetUseDateTimeStamp(False:C215)
		LogConfig_SetUseProcessNumber(False:C215)
		$configObj:=LogConfig__GetConfigObj
		UnitTest_Assert(Not:C34($configObj.showDateTimeStamp); "Date/time stamp flag should be false")
		UnitTest_Assert(Not:C34($configObj.showProcessNumber); "Process number flag should be false")
		
		LogConfig_SetUseDateTimeStamp(True:C214)
		LogConfig_SetUseProcessNumber(True:C214)
		UnitTest_Assert($configObj.showDateTimeStamp; "Date/time stamp flag should be true")
		UnitTest_Assert($configObj.showProcessNumber; "Process number flag should be true")
		
	: ($action="Set End Of Line")
		LogConfig_SetEndOfLine("\n")
		$configObj:=LogConfig__GetConfigObj
		UnitTest_Assert($configObj.eol="\n"; "Expected custom EOL to persist")
		
		LogConfig_SetEndOfLine("native")
		$eolNative:=LogConfig__GetConfigObj.eol
		UnitTest_Assert($eolNative#""; "Expected native EOL to resolve to non-blank value")
		
	: ($action="Named Log Defaults")
		$namedObj:=LogConfig__GetNamedLog("UnitTestNamed")
		UnitTest_Assert($namedObj.name="UnitTestNamed"; "Expected default named log object name")
		UnitTest_Assert($namedObj.fileName="UnitTestNamed Log.txt"; "Expected default named log file name")
		UnitTest_Assert($namedObj.customFolderPath=""; "Expected blank custom folder by default")
		
	: ($action="Named Log Update")
		LogConfig__UpdateNamedLog("UnitTestNamed"; "CustomFile"; ""; "")
		$namedObj:=LogConfig__GetNamedLog("UnitTestNamed")
		UnitTest_Assert($namedObj.fileName="CustomFile Log.txt"; "Expected update helper to enforce Log.txt suffix")
		
	: ($action="AppLog File Name Setter")
		LogConfig_SetAppLogFileName("yyyy-mm-dd App")
		$namedObj:=LogConfig__GetNamedLog("AppLog")
		UnitTest_Assert($namedObj.fileName="yyyy-mm-dd App Log.txt"; "Expected AppLog file name update")
		
	: ($action="Named File Path Generation")
		$folder:=Defaults_GetLogFolder
		LogConfig_SetDefaultFolder($folder; "yyyy"+$separator)
		LogConfig_SetAppLogFileName("TestApp")
		$path:=LogConfig_GetAppLogFilePath
		$yearTxt:=String:C10(Year of:C25(Current date:C33))
		UnitTest_Assert(Position:C15($yearTxt+$separator; $path)>0; "Expected dynamic year folder in generated AppLog path")
		UnitTest_Assert(Position:C15("TestApp Log.txt"; $path)>0; "Expected configured AppLog file name in path")
		
		LogConfig_SetCriticalLogName("CriticalTest.txt")
		$path:=LogConfig_GetCriticalLogFilePth
		UnitTest_Assert(Position:C15("CriticalTest.txt"; $path)>0; "Expected critical file name in critical log path")
		
	: ($action="Path Helpers")
		$path:="root"+$separator+"child"+$separator+"file.txt"
		UnitTest_Assert(File_GetFileName($path)="file.txt"; "File_GetFileName should return final path segment")
		UnitTest_Assert(File_GetFolderName($path)=("root"+$separator+"child"+$separator); "File_GetFolderName should return parent folder path")
		UnitTest_Assert(Folder_ParentName("root"+$separator+"child"+$separator+"deep"+$separator)=("root"+$separator+"child"+$separator); "Folder_ParentName should return immediate parent folder")
		
	: ($action="Array Helpers")
		ARRAY TEXT:C222($arrTxt; 0)
		Array_ConvertFromTextDelimited(->$arrTxt; "A,B,C")
		UnitTest_Assert(Size of array:C274($arrTxt)=3; "Delimited conversion should create 3 elements")
		UnitTest_Assert($arrTxt{2}="B"; "Second parsed token should be B")
		
		Array_SetSize(5; ->$arrTxt)
		UnitTest_Assert(Size of array:C274($arrTxt)=5; "Array_SetSize should grow array")
		Array_SetSize(2; ->$arrTxt)
		UnitTest_Assert(Size of array:C274($arrTxt)=2; "Array_SetSize should shrink array")
		
		Array_Empty(->$arrTxt)
		UnitTest_Assert(Size of array:C274($arrTxt)=0; "Array_Empty should clear array")
		
	: ($action="Build Number Roundtrip")
		BuildNo_SetBuildNo_LogComp("2026"; "r2"; "20260407")
		$configObj:=BuildNo_GetBuildNo_LogComp
		UnitTest_Assert($configObj.releaseYear="2026"; "BuildNo releaseYear should roundtrip")
		UnitTest_Assert($configObj.releaseNo="r2"; "BuildNo releaseNo should roundtrip")
		UnitTest_Assert($configObj.buildNo="20260407"; "BuildNo buildNo should roundtrip")
		UnitTest_Assert($configObj.versionShort="2026.r2"; "BuildNo versionShort should be derived")
		
	: ($action="Platform Helpers")
		UnitTest_Assert((Utility_OnMac && (Not:C34(Utility_OnWindows))) || ((Not:C34(Utility_OnMac)) && Utility_OnWindows); "Expected Utility_OnMac and Utility_OnWindows to be logical opposites")
		
	: ($action="Worker Process Name")
		UnitTest_Assert(Worker_GetProcessName="W_Logger"; "Worker process name should be W_Logger")
		UnitTest_Assert((Log_isWorkerShutdown=True:C214) || (Log_isWorkerShutdown=False:C215); "Log_isWorkerShutdown should return a boolean")
		
End case 