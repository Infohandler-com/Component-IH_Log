//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay_OpenWindow (FormLabel)
// 
// DESCRIPTION
//   Opens the main log window.
//   Called by the "Log_OpenDisplayWindow" method.
//
C_TEXT:C284($1)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
//   Mod: DB (06/05/2017) - Added parm to save the log display's window position
// ----------------------------------------------------

C_LONGINT:C283($winRef)
$winRef:=Open form window:C675("LogDisplayer"; Plain form window:K39:10; *)
LogConfig__SetAppLog_WinRef($winRef)

If (Asserted:C1132(Count parameters:C259=1))
	SET WINDOW TITLE:C213($1; $winRef)
Else 
	SET WINDOW TITLE:C213("Log Window"; $winRef)
End if 

DIALOG:C40("LogDisplayer")
