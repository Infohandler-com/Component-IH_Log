
If (Not:C34(Is compiled mode:C492))
	ARRAY TEXT:C222($at_MethodNames; 0)
	METHOD GET NAMES:C1166($at_MethodNames)
	If (Find in array:C230($at_MethodNames; "CodeAnalysis_GetAssetInfo")>0)
		ALERT:C41("The \"CodeAnalysis_GetAssetInfo\" method exists in the structure. It needs to be removed.")
		ABORT:C156
	End if 
End if 