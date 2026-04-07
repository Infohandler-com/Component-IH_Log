//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_Init ()
// 
// DESCRIPTION
//   Handles the initalization of any process vars for
//   the log worker process.
//
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
//   Mod by: Dani Beaubien (02/03/2020) - Updated to use log config object
// ----------------------------------------------------

If (isLogWorkerProcess)
	var WP_LOG_isInitd : Boolean
	If (Not:C34(WP_LOG_isInitd))
		WP_LOG_isInitd:=True:C214
		
		var WP_Cache_count : Integer
		
		ARRAY TEXT:C222(WP_Cache_filePaths; 0)
		ARRAY TEXT:C222(WP_Cache_logText; 0)
	End if 
End if 