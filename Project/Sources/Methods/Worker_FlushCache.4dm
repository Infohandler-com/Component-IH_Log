//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_FlushCache () 
// 
// DESCRIPTION
//   Writes any cached log text to disk
//
// ----------------------------------------------------
// HISTORY
//   Created by: DB (05/21/2017)
// ----------------------------------------------------

Worker_Init

If (WP_Cache_count>0)
	C_LONGINT:C283($i)
	For ($i; 1; Size of array:C274(WP_Cache_filePaths))
		Worker__AppendToTextFile(WP_Cache_filePaths{$i}; WP_Cache_logText{$i})
	End for 
	
	// Reset the cache
	DELETE FROM ARRAY:C228(WP_Cache_filePaths; 1; Size of array:C274(WP_Cache_filePaths))
	DELETE FROM ARRAY:C228(WP_Cache_logText; 1; Size of array:C274(WP_Cache_logText))
	WP_Cache_count:=0
End if 