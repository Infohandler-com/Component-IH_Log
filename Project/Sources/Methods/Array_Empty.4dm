//%attributes = {"invisible":true,"preemptive":"capable"}
// Method: Array_Empty (array of values)
// Method: Array_Empty (pointer to array)
// 
// DESCRIPTION
//   Removes any and all elements in the array
//
// PARAMETERS:
#DECLARE($array : Pointer)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=1)

var $previous_on_error : Text
$previous_on_error:=Method called on error:C704

ON ERR CALL:C155("OnErr_GENERIC_Minimal")
OnErr_ClearError

var $pos : Integer
$pos:=Size of array:C274($array->)
If ($pos>0)
	DELETE FROM ARRAY:C228($array->; 1; $pos)
End if 

ON ERR CALL:C155($previous_on_error)
