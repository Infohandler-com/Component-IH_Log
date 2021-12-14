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


C_POINTER:C301($vp_logCountStr)
$vp_logCountStr:=OBJECT Get data source:C1265(*; "numLogsStr2")

Case of 
	: (Is nil pointer:C315($vp_logCountStr))
		// DO NOTHING
		
	: (Size of array:C274(at_LogNameTabControl)=0)
		$vp_logCountStr->:="no log"
		
	: (Size of array:C274(at_LogNameTabControl)=1)
		$vp_logCountStr->:="1 log"
		
	Else 
		$vp_logCountStr->:=String:C10(Size of array:C274(at_LogNameTabControl))+" logs"
End case 