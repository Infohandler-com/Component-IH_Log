//%attributes = {"invisible":true,"preemptive":"capable"}
// (PM) Array_SetSize
// Changes the size of one or multiple arrays
// $1 = Size
// $2 etc. = Pointers to arrays

#DECLARE($size : Integer)
var ${2}; $array : Pointer  // TODO: Convert to variadic declaration in 21 LTS
var $param; $currentSize : Integer

var $vt_prevOnErr : Text
$vt_prevOnErr:=Method called on error:C704

ON ERR CALL:C155("OnErr_GENERIC_Minimal")
OnErr_ClearError

For ($param; 2; Count parameters:C259)
	
	$array:=${$param}
	$currentSize:=Size of array:C274($array->)
	Case of 
		: ($currentSize<$size)
			INSERT IN ARRAY:C227($array->; $currentSize+1; $size-$currentSize)
		: ($currentSize>$size)
			DELETE FROM ARRAY:C228($array->; $size+1; $currentSize-$size)
	End case 
	
End for 

ON ERR CALL:C155($vt_prevOnErr)
