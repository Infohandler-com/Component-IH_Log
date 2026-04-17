//%attributes = {"invisible":true,"preemptive":"incapable"}
// UnitTest_Setup_IHLog
//
// This is the place to setup your testcases
// ----------------------------------------------------

UnitTest_Init("all_soft")

// IH_Log component test cases
UnitTest_AddTestCase("Worker__UnitTests")
UnitTest_AddTestCase("IHLog__UnitTests")

If (Structure file:C489(*)=Structure file:C489)  // Only open dialog if this structure is the host
	UnitTest_ShowDialog
End if 