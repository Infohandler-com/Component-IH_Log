//%attributes = {"invisible":true,"preemptive":"capable"}
// STR_GetLogLevelFromLogType (logType) : logLevel
// STR_GetLogLevelFromLogType (text) : longint
// 
// DESCRIPTION
//   Converts the logType to a logLevel number.
//   -1 means undefined type.
//   Larger #s are higher levels.
//
C_TEXT:C284($1; $logType)
C_LONGINT:C283($2; $logLevel)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
// ----------------------------------------------------

$logLevel:=0
If (Asserted:C1132(Count parameters:C259=1))
	$logType:=$1
	
	Case of 
		: ($logType="")
			$logLevel:=1000
			
		: ($logType="INFO")
			$logLevel:=1
			
		: ($logType="WARN")
			$logLevel:=2
			
		: ($logType="ERR")
			$logLevel:=3
			
		: ($logType="FORCED") | ($logType="DEBUG") | ($logType="DEV")
			$logLevel:=99
			
		: ($logType="CRITICALERR")
			$logLevel:=100
			
		Else 
			$logLevel:=-1
	End case 
	
End if 
$0:=$logLevel