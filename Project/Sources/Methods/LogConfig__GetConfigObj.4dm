//%attributes = {"invisible":true,"preemptive":"capable"}
// LogConfig__GetConfigObj () : configSharedObject
//
// DESCRIPTION
//   Returns the properly initalized configuation shared
//   object from global 4D Storage.
//
// ----------------------------------------------------
// HISTORY
//   Created by: Dani Beaubien (02/03/2020)
//   Mod by: Dani Beaubien (07/11/2022) - Reworked order of the shared object creation
// ----------------------------------------------------
#DECLARE() : Object
var _log_Config : Object
Case of 
	: (Storage:C1525.logConfig=Null:C1517)
		var $logDetailsObj : Object
		$logDetailsObj:=New shared object:C1526
		Use ($logDetailsObj)
			$logDetailsObj.filename_criticalErrorLog:="AppLog - Critical Errors Log.txt"
			$logDetailsObj.default_folderPath:=Defaults_GetLogFolder  // default for all logs
			$logDetailsObj.default_dynamicFolderLabel:=""
		End use 
		
		_log_Config:=New shared object:C1526
		Use (_log_Config)
			_log_Config.enableDebugMode:=False:C215
			_log_Config.loggingLevel:=0  // 0 = Capture Everything; see "STR_GetLogLevelFromLogType" for detail
			_log_Config.numberOfLogsToCacheBeforeFlush:=1000
			_log_Config.showProcessNumber:=True:C214
			_log_Config.showDateTimeStamp:=True:C214
			_log_Config.loggingWindowRef:=0
			
			If (True:C214)  // REMOVE USAGE OF THESE (use what is in namedLogs instead)
				_log_Config.filename_criticalErrorLog:="AppLog - Critical Errors Log.txt"
				_log_Config.filename_applicationLog:="AppLog Log.txt"
				_log_Config.logFolder_root:=Defaults_GetLogFolder  // default for all logs
			End if 
			_log_Config.namedLogs:=$logDetailsObj
			_log_Config.eol:=Char:C90(Carriage return:K15:38)  // support custom end-of-line characters
		End use 
		
		Use (Storage:C1525)
			Storage:C1525.logConfig:=_log_Config
		End use 
		
		LogConfig__UpdateNamedLog("AppLog"; ""; ""; "")  // add details for the AppLog
		
		
	: (_log_Config=Null:C1517)
		_log_Config:=Storage:C1525.logConfig
		
	Else 
		// do nothing since _log_Config already defined
End case 

return _log_Config