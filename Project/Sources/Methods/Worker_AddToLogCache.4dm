//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker_AddToLogCache (filePath; text2Append)
// Worker_AddToLogCache (text; text) 
// 
// DESCRIPTION
//   Appends the information to the cache of items to write to disk.
//
C_TEXT:C284($1; $vt_filePath)
C_TEXT:C284($2; $vt_text2Append)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/27/2017)
// ----------------------------------------------------

ASSERT:C1129(Count parameters:C259=2)
$vt_filePath:=$1
$vt_text2Append:=$2

Worker_Init
WP_Cache_count:=WP_Cache_count+1

C_LONGINT:C283($pos)
$pos:=Find in array:C230(WP_Cache_filePaths; $vt_filePath)
If ($pos>0)
	WP_Cache_logText{$pos}:=WP_Cache_logText{$pos}+$vt_text2Append
Else 
	APPEND TO ARRAY:C911(WP_Cache_filePaths; $vt_filePath)
	APPEND TO ARRAY:C911(WP_Cache_logText; $vt_text2Append)
	$pos:=Size of array:C274(WP_Cache_filePaths)
End if 

