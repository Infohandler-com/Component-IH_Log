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
// MODIFICATION HISTORY:
//   Added: DB (7/17/03 @ 15:28:57)
// ----------------------------------------------------

ASSERT:C1129(Count parameters:C259=1)

C_TEXT:C284($1; $Folder_vt_fullPath)
$Folder_vt_fullPath:=$1

If ($Folder_vt_fullPath#"")
	If (Not:C34(Folder_DoesExist($Folder_vt_fullPath)))
		CREATE FOLDER:C475($Folder_vt_fullPath; *)
	End if 
End if 
