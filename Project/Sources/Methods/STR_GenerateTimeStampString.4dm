//%attributes = {"invisible":true,"preemptive":"capable"}
// STR_GenerateTimeStampString (date; time) : TimeStampString
// STR_GenerateTimeStampString (date; time) : text
// 
// DESCRIPTION
//   Generates a time stampstring.
//   Example "04/26/2017 17:54:49"
//
#DECLARE($vd_date : Date; $vh_time : Time)->$vt_timeStampString : Text

If (Asserted:C1132(Count parameters:C259=2))
	$vt_timeStampString:=Date2String($vd_date; "MM/DD/YYYY ")
	$vt_timeStampString+=String:C10($vh_time; HH MM SS:K7:1)
End if 
