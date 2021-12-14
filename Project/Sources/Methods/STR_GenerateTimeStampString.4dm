//%attributes = {"invisible":true,"preemptive":"capable"}
// STR_GenerateTimeStampString (date; time) : TimeStampString
// STR_GenerateTimeStampString (date; time) : text
// 
// DESCRIPTION
//   Generates a time stampstring.
//   Example "04/26/2017 17:54:49"
//
C_DATE:C307($1; $vd_date)
C_TIME:C306($2; $vh_time)
C_TEXT:C284($0; $vt_timeStampString)
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/26/2017)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=2))
	$vd_date:=$1
	$vh_time:=$2
	
	$vt_timeStampString:=Date2String($vd_date; "MM/DD/YYYY ")
	$vt_timeStampString:=$vt_timeStampString+String:C10($vh_time; HH MM SS:K7:1)
End if 

$0:=$vt_timeStampString