//%attributes = {"invisible":true,"preemptive":"incapable"}
// BuildNo_SetBuildNo_LogComp (year; releaseNo; buildNo)
// BuildNo_SetBuildNo_LogComp (text; text; text)
// 
// DESCRIPTION
//   Stores the build no object for the component.
//   For example: {"releaseYear":"2017","releaseNo":"r1","buildNo":"20170529","versionShort":"2017.r1","versionLong":"2017.r1 (build 20170529)"}
//   
//   NOTE: Cannot be run in a pre-emptive process.
//   NOTE: Private to the component
//
#DECLARE($string_year : Text; $string_release_number : Text; $string_build_number : Text)
// ----------------------------------------------------
ASSERT:C1129(Count parameters:C259=3)

// Construct the bulid No obj
var $build_number_object : Object
$build_number_object:=JSON Parse:C1218("{}")
OB SET:C1220($build_number_object; "releaseYear"; $string_year)
OB SET:C1220($build_number_object; "releaseNo"; $string_release_number)
OB SET:C1220($build_number_object; "buildNo"; $string_build_number)
OB SET:C1220($build_number_object; "versionShort"; $string_year+"."+$string_release_number)
OB SET:C1220($build_number_object; "versionLong"; $string_year+"."+$string_release_number+" (build "+$string_build_number+")")

ARRAY TEXT:C222($at_buildNo; 1)
$at_buildNo{1}:=JSON Stringify:C1217($build_number_object)

// Save it into the structure
ARRAY TO LIST:C287($at_buildNo; "BuildNo")
