//%attributes = {"invisible":true,"preemptive":"capable"}
// STR_IsOneOf (srcTxt; choice1; ... ; choiceN) : match
// STR_IsOneOf (txt; txt; ... ; txt) : boolean
// 
// DESCRIPTION
//   Returns true is the first parameter matches one of the other
//   parameters. Use this method to see if the value is part of a
//   certain list.
//
#DECLARE($vt_srcText : Text)->$vb_matchWasFound : Boolean
var ${2} : Text  // TODO: Convert to variadic declaration in 21 LTS

ASSERT:C1129(Count parameters:C259>=2; Current method name:C684+" expects at least 2 parameters.")

var $i : Integer
For ($i; 2; Count parameters:C259)
	If ($vt_srcText=${$i})
		$vb_matchWasFound:=True:C214
		break
	End if 
End for 
