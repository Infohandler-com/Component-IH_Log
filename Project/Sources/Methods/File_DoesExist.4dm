//%attributes = {"invisible":true,"preemptive":"capable"}
// File_DoesExist (path to file) : does exist
// File_DoesExist (text) : boolean
// 
// DESCRIPTION:
//   Returns true if the file exists. It will create any directories if
//   are missing.
//
#DECLARE($file_full_path : Text)->$does_file_exist : Boolean
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

If ($file_full_path#"")
	Folder_VerifyExistance(Folder_ParentName($file_full_path))
	
	If (Test path name:C476($file_full_path)=Is a document:K24:1)
		$does_file_exist:=True:C214
	End if 
End if 
