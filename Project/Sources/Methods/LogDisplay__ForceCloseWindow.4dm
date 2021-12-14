//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay__ForceCloseWindow (parm1; parm2; ...) : result
// LogDisplay__ForceCloseWindow (parm1; parm2; ...) : result
// 
// DESCRIPTION
//   
//
// ----------------------------------------------------
// HISTORY
//   Created by: DB (05/01/2017)
// ----------------------------------------------------

DELAY PROCESS:C323(Current process:C322; 10)  // Slight delay
POST OUTSIDE CALL:C329(Current process:C322)  // Force an "On Outside Call" form event
