//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_AppendToFile (logType; logLevel; text2Append)
// 
// DESCRIPTION
//   Appends the provided text to the specified app log.
// ----------------------------------------------------
#DECLARE($logName : Text; $vd_date : Date; $vh_time : Time; $vl_processNo : Integer; $logType : Text; $vt_text2Append : Text; $cmd1 : Text; $cmd2 : Text; $cmd3 : Text)
If (Not:C34(isLogWorkerProcess))
	return 
End if 

ASSERT:C1129(Count parameters:C259=9)

var $configObj : Object
$configObj:=LogConfig__GetConfigObj

If ($logType="CRITICALERR")  // push to regular log as well.
	Worker_AppendToFile($logName; $vd_date; $vh_time; $vl_processNo; "FORCED"; "[CRITICALERR] "+$vt_text2Append; $cmd1; $cmd2; $cmd3)
End if 

If (($logType#"DEBUG") || $configObj.enableDebugMode)
	var $vl_logLevel : Integer
	$vl_logLevel:=STR_GetLogLevelFromLogType($logType)
	
	If (Asserted:C1132($vl_logLevel>0))
		Worker_Init
		
		If ($vl_logLevel>=$configObj.loggingLevel)
			var $incTS; $incProcNo; $suppressDisplay : Boolean
			$incTS:=$configObj.showDateTimeStamp
			$incProcNo:=$configObj.showProcessNumber
			$suppressDisplay:=False:C215
			If (STR_IsOneOf("noTimeStamp"; $cmd1; $cmd2; $cmd3))
				$incTS:=False:C215
			End if 
			If (STR_IsOneOf("noProc#"; $cmd1; $cmd2; $cmd3))
				$incProcNo:=False:C215
			End if 
			If (STR_IsOneOf("beQuiet"; $cmd1; $cmd2; $cmd3))
				$suppressDisplay:=True:C214
			End if 
			
			// Prepend the date/time and process no if indicated
			var $vt_preText : Text
			Case of 
				: ($incTS && $incProcNo)
					$vt_preText:=STR_GenerateTimeStampString($vd_date; $vh_time)
					$vt_preText+=" [p"+String:C10($vl_processNo; "000")+"]: "
					
				: ($incTS)
					$vt_preText:=STR_GenerateTimeStampString($vd_date; $vh_time)+": "
					
				: ($incProcNo)
					$vt_preText:="[p"+String:C10($vl_processNo; "000")+"]: "
					
				Else 
					$vt_preText:=""
			End case 
			
			If (Not:C34(STR_IsOneOf($logType; ""; "INFO"; "FORCED")))
				$vt_preText+="["+$logType+"] "
			End if 
			If (Storage:C1525.logConfig.eol#"\r")  // support custom end-of-line characters
				$vt_text2Append:=Replace string:C233($vt_text2Append; "\r"; Storage:C1525.logConfig.eol)
			End if 
			$vt_text2Append:=$vt_preText+$vt_text2Append+Storage:C1525.logConfig.eol
			
			var $vt_pathToLogFile; $criticalErrorLogFileName : Text
			If ($vl_logLevel=100)  // handle the critical error logging
				$criticalErrorLogFileName:=$configObj.filename_criticalErrorLog
				$vt_pathToLogFile:=Worker__GetLogFilePathByName($logName; $vd_date; $criticalErrorLogFileName)
				$logName:=Replace string:C233(File_GetFileName($criticalErrorLogFileName); ".txt"; "")
			Else 
				$vt_pathToLogFile:=Worker__GetLogFilePathByName($logName; $vd_date)
			End if 
			
			var $OK : Boolean
			Worker_AddToLogCache($vt_pathToLogFile; $vt_text2Append)
			If (WP_Cache_count>$configObj.numberOfLogsToCacheBeforeFlush)
				Worker_FlushCache
			End if 
			
			
			If ($configObj.loggingWindowRef#0) && (Not:C34($suppressDisplay))
				CALL FORM:C1391($configObj.loggingWindowRef; "LogDisplay__AddToBodyText"; $logName; $vt_text2Append; WP_Cache_count)
			End if 
			
		End if 
	End if 
End if 