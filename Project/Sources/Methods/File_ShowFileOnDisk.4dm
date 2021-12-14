//%attributes = {"invisible":true,"preemptive":"capable"}
// File_ShowFileOnDisk (filePath)
// File_ShowFileOnDisk (text)
// 
// DESCRIPTION
//   Does a "SHOW ON DISK" of the filePath.
//
C_TEXT:C284($1; $filePath)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$filePath:=$1
	
	C_BOOLEAN:C305($fileDoesExist)
	$fileDoesExist:=File_DoesExist($filePath)
	
	If (Not:C34($fileDoesExist)) & ($filePath="@ Log.txt")  // Try it with different extension
		$filePath:=Replace string:C233($filePath; " log.txt"; ".txt")
		$fileDoesExist:=File_DoesExist($filePath)
	End if 
	
	Case of 
		: ($fileDoesExist) & (Folder_DoesExist($filePath))
			SHOW ON DISK:C922($filePath; *)
			
		: ($fileDoesExist)
			SHOW ON DISK:C922($filePath)
			
		Else 
			ALERT:C41("Not able to locate the log file:\r"+$1)
	End case 
	
End if 