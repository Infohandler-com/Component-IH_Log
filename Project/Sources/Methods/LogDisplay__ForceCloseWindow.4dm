//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay__ForceCloseWindow (parm1; parm2; ...) : result
// LogDisplay__ForceCloseWindow (parm1; parm2; ...) : result
// 
// ----------------------------------------------------

DELAY PROCESS:C323(Current process:C322; 10)  // Slight delay
POST OUTSIDE CALL:C329(Current process:C322)  // Force an "On Outside Call" form event