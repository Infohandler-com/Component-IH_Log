//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker__AppendToTextFile (filePath; text2Append) : wasDone
// 
// DESCRIPTION
//   Appends the text to the file.
//
#DECLARE($file_platformPath : Text; $text_to_append : Text)->$was_done : Boolean
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=2)
$was_done:=False:C215

var $log_file : 4D:C1709.File
$log_file:=File:C1566($file_platformPath; fk platform path:K87:2)

// set contents if file doesn't exist
If (Not:C34($log_file.exists))
	$log_file.setText($text_to_append)
	$was_done:=True:C214
	return 
End if 

var $current_onErr : Text
$current_onErr:=Method called on error:C704
ON ERR CALL:C155("OnErr_GENERIC_Minimal")
OnErr_ClearError

var $handler : 4D:C1709.FileHandle
$handler:=$log_file.open("append")
If ($handler#Null:C1517) & (gError=0)
	$handler.writeText($text_to_append)
	$handler:=Null:C1517  // forces the resource to be released
	$was_done:=True:C214
End if 

ON ERR CALL:C155($current_onErr)
