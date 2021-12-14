//%attributes = {"invisible":true,"preemptive":"capable"}
// Utility_OnWindows () : isWindows
// Utility_OnWindows () : boolean
//
// DESCRIPTION
//   Are we running on Windows?
//
C_BOOLEAN:C305($0; $b_onWindows)  // Are we running on Windows?
//---------------------------------------------------
// HISTORY
//   Created by: Jeremy Sullivan HD Industries, Inc (http://www.hdind.com) (7/26/2001)
//   Mod: DB (03/09/2017) - No longer user interprocess var
//---------------------------------------------------

$0:=False:C215

C_BOOLEAN:C305(_SYS_OnWindowCheckDone)
C_BOOLEAN:C305(_SYS_OnWindows)
If (Not:C34(_SYS_OnWindowCheckDone))
	_SYS_OnWindowCheckDone:=True:C214
	
	C_LONGINT:C283($l_platform; $l_system; $l_machine)
	
	$b_onWindows:=False:C215
	$l_platform:=0
	$l_system:=0
	$l_machine:=0
	
	_O_PLATFORM PROPERTIES:C365($l_platform; $l_system; $l_machine)
	$b_onWindows:=($l_platform=Windows:K25:3)
	
	_SYS_OnWindows:=$b_onWindows
End if 

$0:=_SYS_OnWindows