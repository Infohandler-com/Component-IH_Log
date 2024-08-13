//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay__RefreshLogCountStr ()
// 
// DESCRIPTION
//   Refresh the log count on the log display dialog
//
// ----------------------------------------------------
// HISTORY
//   Created by: DB (06/09/2017)
// ----------------------------------------------------

Case of 
	: (Form:C1466=Null:C1517)
		// DO NOTHING
		
	: (Size of array:C274(at_LogNameTabControl)=0)
		Form:C1466.numLogsStr:="no log"
		
	: (Size of array:C274(at_LogNameTabControl)=1)
		Form:C1466.numLogsStr:="1 log"
		
	Else 
		Form:C1466.numLogsStr:=String:C10(Size of array:C274(at_LogNameTabControl))+" logs"
End case 