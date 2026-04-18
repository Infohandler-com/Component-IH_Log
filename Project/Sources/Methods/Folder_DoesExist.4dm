//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// METHOD: Folder_DoesExist (path to folder) : does exist
// 
// DESCRIPTION:
//   Returns true if the folder exists
// ----------------------------------------------------
// PARAMETERS:
//   $1: path to folder
// RETURNS:
//   $0: does exist
// ----------------------------------------------------
#DECLARE($folder_full_path : Text)->$does_folder_exist : Boolean
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

If ($folder_full_path#"")
	If (Test path name:C476($folder_full_path)=Is a folder:K24:2)
		$does_folder_exist:=True:C214
	End if 
End if 
