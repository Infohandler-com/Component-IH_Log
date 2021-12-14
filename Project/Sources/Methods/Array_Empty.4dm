//%attributes = {"invisible":true,"preemptive":"capable"}
// Method: Array_Empty (array of values)
// Method: Array_Empty (pointer to array)
// 
// DESCRIPTION
//   Removes any and all elements in the array
//
// PARAMETERS:
C_POINTER:C301($1; $arrayPtr)
// RETURNS:
//   none
// ----------------------------------------------------
// CALLED BY
//   
// ----------------------------------------------------
// HISTORY
//    Created by: DB (09/19/04)
// ----------------------------------------------------

If (Asserted:C1132(Count parameters:C259=1))
	$arrayPtr:=$1
	
	C_TEXT:C284($vt_prevOnErr)
	$vt_prevOnErr:=Method called on error:C704
	
	ON ERR CALL:C155("OnErr_GENERIC_Minimal")
	OnErr_ClearError
	
	C_LONGINT:C283($pos)
	$pos:=Size of array:C274($arrayPtr->)
	If ($pos>0)
		DELETE FROM ARRAY:C228($arrayPtr->; 1; $pos)
	End if 
	
	ON ERR CALL:C155($vt_prevOnErr)
End if   // ASSERT

