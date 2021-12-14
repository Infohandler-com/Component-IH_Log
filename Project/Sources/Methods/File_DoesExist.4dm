//%attributes = {"invisible":true,"preemptive":"capable"}
// File_DoesExist (path to file) : does exist
// File_DoesExist (text) : boolean
// 
// DESCRIPTION:
//   Returns true if the file exists. It will create any directories if
//   are missing.
//
C_TEXT:C284($1; $File_vt_fullPath)  // Path to file
C_BOOLEAN:C305($0; $File_vb_doesExist)  // File does exist
// ----------------------------------------------------
// MODIFICATION HISTORY:
//   Added: DB (7/17/03 @ 15:46:39)
// ----------------------------------------------------

ASSERT:C1129(Count parameters:C259=1)

$File_vb_doesExist:=False:C215
$File_vt_fullPath:=$1

If ($File_vt_fullPath#"")
	Folder_VerifyExistance(Folder_ParentName($File_vt_fullPath))
	
	If (Test path name:C476($File_vt_fullPath)=Is a document:K24:1)
		$File_vb_doesExist:=True:C214
	End if 
End if 

$0:=$File_vb_doesExist