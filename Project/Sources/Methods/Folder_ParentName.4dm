//%attributes = {"invisible":true,"preemptive":"capable"}
//Method: Folder_ParentName
//Created by: Peter, Feb, 2000 11:30
//Called from many places including StartWindows, StartMacintosh
//Returns the Parent Name of the file pathname we pass in
//
// Last Modified by: DB (7/25/03 @ 09:28:20) - added alternate seperator
#DECLARE($full_path : Text; $folder_separator : Text)->$parent_name : Text
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259>=1)
ASSERT:C1129(Count parameters:C259<=2)

If (Count parameters:C259<2)
	$folder_separator:=Folder separator:K24:12
End if 

var $i : Integer
For ($i; Length:C16($full_path); 1; -1)
	If ($full_path[[$i]]=$folder_separator) && ($i#Length:C16($full_path))
		$parent_name:=Substring:C12($full_path; 1; $i)
		$i:=0  //end loop
	End if 
End for 
