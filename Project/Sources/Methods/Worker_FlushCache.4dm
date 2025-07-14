//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_FlushCache () 
// 
// DESCRIPTION
//   Writes any cached log text to disk
//
// ----------------------------------------------------

Worker_Init

If (WP_Cache_count=0)
	return 
End if 

var $i : Integer
For ($i; Size of array:C274(WP_Cache_filePaths); 1; -1)
	If (Worker__AppendToTextFile(WP_Cache_filePaths{$i}; WP_Cache_logText{$i}))
		DELETE FROM ARRAY:C228(WP_Cache_filePaths; $i; 1)
		DELETE FROM ARRAY:C228(WP_Cache_logText; $i; 1)
	End if 
End for 

WP_Cache_count:=Size of array:C274(WP_Cache_filePaths)