//%attributes = {"invisible":true,"preemptive":"capable"}
// File_GetFolderName (filePath) : folderName
// File_GetFolderName (text) : text
// 
// DESCRIPTION
//   Given the path to a document, returns the path
//   to the folder the document is in.
//
#DECLARE($document_path : Text)->$folder_path : Text
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

If ($document_path=("@"+Folder separator:K24:12))
	$document_path:=Substring:C12($document_path; 1; Length:C16($document_path)-Length:C16(Folder separator:K24:12))
End if 

var $hitFolderSeparator : Boolean
var $i : Integer
For ($i; Length:C16($document_path); 1; -1)
	If ($document_path[[$i]]=Folder separator:K24:12)
		$hitFolderSeparator:=True:C214
	End if 
	If ($hitFolderSeparator)
		$folder_path:=$document_path[[$i]]+$folder_path
	End if 
End for 
