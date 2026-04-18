//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// METHOD: Folder_VerifyExistance (path to folder)
// 
// DESCRIPTION:
//   Creates a folder if it does not exist. If necessary, it will
//   recursively create the parent folders as well.
// ----------------------------------------------------
// PARAMETERS:
//   $1: path to folder
// RETURNS:
//   none
// ----------------------------------------------------
#DECLARE($folder_full_path : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

If ($folder_full_path#"")
	If (Not:C34(Folder_DoesExist($folder_full_path)))
		CREATE FOLDER:C475($folder_full_path; *)
	End if 
End if 
