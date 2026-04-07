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
// MODIFICATION HISTORY:
//   Added: DB (7/17/03 @ 15:46:39)
// ----------------------------------------------------
#DECLARE($Folder_vt_fullPath : Text)->$Folder_vb_doesExist : Boolean
ASSERT:C1129(Count parameters:C259=1)

If ($Folder_vt_fullPath#"")
	If (Test path name:C476($Folder_vt_fullPath)=Is a folder:K24:2)
		$Folder_vb_doesExist:=True:C214
	End if 
End if 
