//%attributes = {"invisible":true,"preemptive":"capable"}
// File_GetFolderName (filePath) : folderName
// File_GetFolderName (text) : text
// 
// DESCRIPTION
//   Given the path to a document, returns the path
//   to the folder the document is in.
//
#DECLARE($vt_docPath : Text)->$vt_folderPath : Text
ASSERT:C1129(Count parameters:C259=1)

If ($vt_docPath=("@"+Folder separator:K24:12))
	$vt_docPath:=Substring:C12($vt_docPath; 1; Length:C16($vt_docPath)-Length:C16(Folder separator:K24:12))
End if 

var $hitFolderSeparator : Boolean
var $i : Integer
For ($i; Length:C16($vt_docPath); 1; -1)
	If ($vt_docPath[[$i]]=Folder separator:K24:12)
		$hitFolderSeparator:=True:C214
	End if 
	If ($hitFolderSeparator)
		$vt_folderPath:=$vt_docPath[[$i]]+$vt_folderPath
	End if 
End for 
