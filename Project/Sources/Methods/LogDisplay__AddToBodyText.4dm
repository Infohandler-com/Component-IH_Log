//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay__AddToBodyText (logName; label; numItemsInLogCache)
// LogDisplay__AddToBodyText (logName; label; numItemsInLogCache)
// 
// DESCRIPTION
//   Adds to the body text on the window.
//
#DECLARE($vt_logName : Text; $label : Text; $wp_cache_count : Integer)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=3)

var WP_Cache_count : Integer
var TextVar : Text

WP_Cache_count:=$wp_cache_count

var $currentChoice : Text
$currentChoice:=at_LogNameTabControl{at_LogNameTabControl}

If (Find in array:C230(at_LogNameTabControl; $vt_logName)<0)
	APPEND TO ARRAY:C911(at_LogNameTabControl; $vt_logName)
	APPEND TO ARRAY:C911(at_LogNameContent; "")
	
	SORT ARRAY:C229(at_LogNameTabControl; at_LogNameContent; >)
	at_LogNameTabControl:=Find in array:C230(at_LogNameTabControl; $currentChoice)
	
	LogDisplay__RefreshLogCountStr
End if 

var $pos : Integer
$pos:=Find in array:C230(at_LogNameTabControl; $vt_logName)
at_LogNameContent{$pos}:=$label+at_LogNameContent{$pos}

If (Length:C16(at_LogNameContent{$pos})>11252)  // > 11k
	at_LogNameContent{$pos}:=Substring:C12(at_LogNameContent{$pos}; 1; 10240)  // reduce to 10k
End if 

// Is the current log being "viewed"
If ($vt_logName=at_LogNameTabControl{at_LogNameTabControl})
	TextVar:=at_LogNameContent{$pos}
End if 
