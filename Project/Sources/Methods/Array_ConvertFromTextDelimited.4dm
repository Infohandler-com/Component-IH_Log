//%attributes = {"invisible":true,"preemptive":"capable"}
// Array_ConvertFromTextDelimited (ArrayPtr, srcText{; delimiter})
// Array_ConvertFromTextDelimited (pointer; text{; text})
//
// DESCRIPTION
//   Converts a delimited text string into values
//   in the passed text array.  The delimiter defaults to "," if not supplied.
//
#DECLARE($vp_arrayPtr : Pointer; $vt_srcTxt : Text; $theDelimiter : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259>=2)
ASSERT:C1129(Count parameters:C259<=3)

var $vt_onErrorMethod : Text
OnErr_ClearError
$vt_onErrorMethod:=Method called on error:C704
ON ERR CALL:C155("OnErr_GENERIC")

If (Asserted:C1132((Count parameters:C259=2) || (Count parameters:C259=3)))
	If (Count parameters:C259<3)
		$theDelimiter:=","
	End if 
	
	ARRAY TEXT:C222($vp_arrayPtr->; 0)
	
	var $vl_delSize; $pos : Integer
	$vl_delSize:=Length:C16($theDelimiter)
	
	If ($vt_srcTxt#"")
		$pos:=Position:C15($theDelimiter; $vt_srcTxt; *)
		While ($pos>0)
			APPEND TO ARRAY:C911($vp_arrayPtr->; Substring:C12($vt_srcTxt; 1; $pos-1))
			$vt_srcTxt:=Substring:C12($vt_srcTxt; $pos+$vl_delSize)
			
			$pos:=Position:C15($theDelimiter; $vt_srcTxt; *)
		End while 
		
		APPEND TO ARRAY:C911($vp_arrayPtr->; $vt_srcTxt)  //   Mod: DB (09/25/2012) - Add the an element for the last line.
	End if 
End if 

ON ERR CALL:C155($vt_onErrorMethod)  // restore our method