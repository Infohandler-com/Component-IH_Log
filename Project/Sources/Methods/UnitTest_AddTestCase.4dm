//%attributes = {"invisible":true,"preemptive":"incapable"}
// (PM) UnitTest_AddTestCase
// Adds a testcase to the unit tests
// $1 = Test case (=project method)
// ----------------------------------------------------
#DECLARE($test_case_to_add : Text)

If (Find in array:C230(UnitTest_TestCases; $test_case_to_add)<1)
	APPEND TO ARRAY:C911(UnitTest_TestCaseEnabled; True:C214)
	APPEND TO ARRAY:C911(UnitTest_TestCases; $test_case_to_add)
End if 

SORT ARRAY:C229(UnitTest_TestCases; UnitTest_TestCaseEnabled; >)