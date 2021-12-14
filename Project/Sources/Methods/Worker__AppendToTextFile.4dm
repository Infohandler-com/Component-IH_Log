//%attributes = {"invisible":true,"preemptive":"capable"}
// Worker__AppendToTextFile (filePath; text2Append) : wasDone
// Worker__AppendToTextFile (text; text) : boolean
// 
// DESCRIPTION
//   Appends the text to the file.
//
C_TEXT:C284($1; $vt_filePath)
C_TEXT:C284($2; $vt_text2Append)
C_BOOLEAN:C305($0; $wasDone)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/27/2017)
// ----------------------------------------------------

ASSERT:C1129(Count parameters:C259=2)

$vt_filePath:=$1
$vt_text2Append:=$2
$wasDone:=False:C215

// Create the file if it doesn't exist
C_TIME:C306($fileRef)
If (Not:C34(File_DoesExist($vt_filePath)))
	CREATE FOLDER:C475(File_GetFolderName($vt_filePath); *)
	$fileRef:=Create document:C266($vt_filePath)
Else 
	$fileRef:=Append document:C265($vt_filePath)
End if 

If (OK=1)
	SEND PACKET:C103($fileRef; $vt_text2Append)
	CLOSE DOCUMENT:C267($fileRef)
	$wasDone:=True:C214
End if 

$0:=$wasDone