//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// LogConfig_SetMaxLinesToCache (numLinesToCache)
// LogConfig_SetMaxLinesToCache (longint)
// 
// DESCRIPTION
//   Set the number of lines that the log component will
//   cache in memory before writing to disk.
//   A value of 0 will force the logs to write immediately.
//   The value must be between 0 and 5000.
//
C_LONGINT:C283($1; $numLinesToCache)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (06/09/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$numLinesToCache:=$1
	
	If ($numLinesToCache>=0) & ($numLinesToCache<=5000)
		
		C_OBJECT:C1216($configObj)
		$configObj:=LogConfig__GetConfigObj
		
		If ($configObj.numberOfLogsToCacheBeforeFlush#$numLinesToCache)
			Use ($configObj)
				$configObj.numberOfLogsToCacheBeforeFlush:=$numLinesToCache
			End use 
		End if 
		
	End if 
	
End if 