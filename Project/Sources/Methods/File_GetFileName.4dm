//%attributes = {"invisible":true,"preemptive":"capable"}
// File_GetFileName (filePath) : filename
// File_GetFileName (text) : text
//
// DESCRIPTION
//   Given the path to a document, returns the document itself.
//
#DECLARE($file_path : Text)->$file_name : Text
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $path_parts : Collection
$path_parts:=Split string:C1554($file_path; Folder separator:K24:12)

If ($path_parts.length>0)
	$file_name:=$path_parts.pop()
End if 
