//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay__AddToBodyText (logName; label; numItemsInLogCache)
// LogDisplay__AddToBodyText (logName; label; numItemsInLogCache)
// 
// DESCRIPTION
//   Adds to the body text on the window.
//
C_TEXT:C284($1; $vt_logName)
C_TEXT:C284($2)
C_LONGINT:C283($3; WP_Cache_count)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
// ----------------------------------------------------

C_TEXT:C284(TextVar)
ASSERT:C1129(Count parameters:C259=3)
$vt_logName:=$2
WP_Cache_count:=$3

C_TEXT:C284($currentChoice)
$currentChoice:=at_LogNameTabControl{at_LogNameTabControl}

If (Find in array:C230(at_LogNameTabControl; $1)<0)
	APPEND TO ARRAY:C911(at_LogNameTabControl; $1)
	APPEND TO ARRAY:C911(at_LogNameContent; "")
	
	SORT ARRAY:C229(at_LogNameTabControl; at_LogNameContent; >)
	at_LogNameTabControl:=Find in array:C230(at_LogNameTabControl; $currentChoice)
	
	LogDisplay__RefreshLogCountStr
End if 

C_LONGINT:C283($pos)
$pos:=Find in array:C230(at_LogNameTabControl; $1)
at_LogNameContent{$pos}:=$2+at_LogNameContent{$pos}

If (Length:C16(at_LogNameContent{$pos})>11252)  // > 11k
	at_LogNameContent{$pos}:=Substring:C12(at_LogNameContent{$pos}; 1; 10240)  // reduce to 10k
End if 

// Is the current log being "viewed"
If ($1=at_LogNameTabControl{at_LogNameTabControl})
	TextVar:=at_LogNameContent{$pos}
End if 
