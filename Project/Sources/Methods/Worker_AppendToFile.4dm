//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_AppendToFile (logType; logLevel; text2Append)
// Worker_AppendToFile (text; text; text)
// 
// DESCRIPTION
//   Appends the provided text to the specified app log.
//
C_TEXT:C284($1; $logName)
C_DATE:C307($2; $vd_date)
C_TIME:C306($3; $vh_time)
C_LONGINT:C283($4; $vl_processNo)
C_TEXT:C284($5; $logType)
C_TEXT:C284($6; $vt_text2Append)
C_TEXT:C284($7; $cmd1)  // special commands
C_TEXT:C284($8; $cmd2)  // special commands
C_TEXT:C284($9; $cmd3)  // special commands
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (isLogWorkerProcess)
	If (Asserted:C1132(Count parameters:C259=9))
		$logName:=$1
		$vd_date:=$2
		$vh_time:=$3
		$vl_processNo:=$4
		$logType:=$5
		$vt_text2Append:=$6
		$cmd1:=$7
		$cmd2:=$8
		$cmd3:=$9
		
		C_OBJECT:C1216($configObj)
		$configObj:=LogConfig__GetConfigObj
		
		If ($logType="CRITICALERR")  // push to regular log as well.
			Worker_AppendToFile($1; $2; $3; $4; "FORCED"; "[CRITICALERR] "+$vt_text2Append; $7; $8; $9)
		End if 
		
		If (($logType#"DEBUG") | $configObj.enableDebugMode)
			C_LONGINT:C283($vl_logLevel)
			$vl_logLevel:=STR_GetLogLevelFromLogType($logType)
			
			If (Asserted:C1132($vl_logLevel>0))
				Worker_Init
				
				If ($vl_logLevel>=$configObj.loggingLevel)
					C_BOOLEAN:C305($incTS; $incProcNo; $suppressDisplay)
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
					C_TEXT:C284($vt_preText)
					Case of 
						: ($incTS & $incProcNo)
							$vt_preText:=STR_GenerateTimeStampString($vd_date; $vh_time)
							$vt_preText:=$vt_preText+" [p"+String:C10($vl_processNo; "000")+"]: "
							
						: ($incTS)
							$vt_preText:=STR_GenerateTimeStampString($vd_date; $vh_time)+": "
							
						: ($incProcNo)
							$vt_preText:="[p"+String:C10($vl_processNo; "000")+"]: "
							
						Else 
							$vt_preText:=""
					End case 
					
					If (Not:C34(STR_IsOneOf($logType; ""; "INFO"; "FORCED")))
						$vt_preText:=$vt_preText+"["+$logType+"] "
					End if 
					$vt_text2Append:=$vt_preText+$vt_text2Append+Char:C90(Carriage return:K15:38)
					
					C_TEXT:C284($vt_pathToLogFile; $criticalErrorLogFileName)
					If ($vl_logLevel=100)  // handle the critical error logging
						$criticalErrorLogFileName:=$configObj.filename_criticalErrorLog
						$vt_pathToLogFile:=Worker__GetLogFilePathByName($logName; $vd_date; $criticalErrorLogFileName)
						$logName:=Replace string:C233(File_GetFileName($criticalErrorLogFileName); ".txt"; "")
					Else 
						$vt_pathToLogFile:=Worker__GetLogFilePathByName($logName; $vd_date)
					End if 
					
					C_BOOLEAN:C305($OK)
					Worker_AddToLogCache($vt_pathToLogFile; $vt_text2Append)
					If (WP_Cache_count>$configObj.numberOfLogsToCacheBeforeFlush)
						Worker_FlushCache
					End if 
					
					
					If ($configObj.loggingWindowRef#0) & (Not:C34($suppressDisplay))
						CALL FORM:C1391($configObj.loggingWindowRef; "LogDisplay__AddToBodyText"; $logName; $vt_text2Append; WP_Cache_count)
					End if 
					
				End if 
			End if 
		End if 
	End if 
End if 