//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay_OpenWindow ({FormLabel})
// 
// DESCRIPTION
//   Opens the main log window.
//   Called by the "Log_OpenDisplayWindow" method.
//
#DECLARE($window_title_optional : Text)
// ----------------------------------------------------

If ($window_title_optional="")
	$window_title_optional:="Application Log Viewer"
End if 

var $winRef : Integer
$winRef:=Open form window:C675("LogDisplayer"; Plain form window:K39:10; *)
LogConfig__SetAppLog_WinRef($winRef)

SET WINDOW TITLE:C213($window_title_optional; $winRef)

DIALOG:C40("LogDisplayer")
