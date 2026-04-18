//%attributes = {"invisible":true,"preemptive":"capable"}
// STR_GenerateTimeStampString (date; time) : TimeStampString
// STR_GenerateTimeStampString (date; time) : text
// 
// DESCRIPTION
//   Generates a time stampstring.
//   Example "04/26/2017 17:54:49"
//
#DECLARE($date : Date; $time : Time)->$timestamp : Text
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=2)

$timestamp:=Date2String($date; "MM/DD/YYYY ")
$timestamp+=String:C10($time; HH MM SS:K7:1)