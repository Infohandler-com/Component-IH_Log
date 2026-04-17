//%attributes = {"invisible":true,"preemptive":"capable"}
// Utility_OnWindows () : isWindows
// Utility_OnWindows () : boolean
//
// DESCRIPTION
//   Are we running on Windows?
// ----------------------------------------------------
#DECLARE()->$b_onWindows : Boolean

var _SYS_OnWindows; _SYS_OnWindowCheckDone : Boolean

If (_SYS_OnWindowCheckDone)
	$b_onWindows:=_SYS_OnWindows
	return 
End if 

If (Not:C34(_SYS_OnWindowCheckDone))
	_SYS_OnWindowCheckDone:=True:C214
	
	$b_onWindows:=Is Windows:C1573
	_SYS_OnWindows:=$b_onWindows
End if 