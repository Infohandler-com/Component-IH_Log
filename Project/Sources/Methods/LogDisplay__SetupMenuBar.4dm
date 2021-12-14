//%attributes = {"invisible":true,"preemptive":"incapable"}
// LogDisplay__SetupMenuBar ()
// 
// DESCRIPTION
//   Creates and sets the menu bar.
//
// ----------------------------------------------------
// HISTORY
//   Created by: DB (04/29/2017)
// ----------------------------------------------------

C_TEXT:C284($_Menu_MenuBar_s; $_Menu_FileMenu_s; $_Menu_EditMenu_s)




// # File Menu
//$_Menu_FileMenu_s:=Create menu

//APPEND MENU ITEM($_Menu_FileMenu_s;"About Component...")
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"Component_About_Menu")

//APPEND MENU ITEM($_Menu_FileMenu_s;"(-")  // Separator line

//APPEND MENU ITEM($_Menu_FileMenu_s;"Preferences...")
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"Component_PrefsDialog_Menu")
//SET MENU ITEM SHORTCUT($_Menu_FileMenu_s;-1;",";Command key mask)  //   Mod: DB (03/07/2017)
//  //SET MENU ITEM PROPERTY($_Menu_FileMenu_s;-1;Start a New Process;1)  // Turn this on

//APPEND MENU ITEM($_Menu_FileMenu_s;"(-")  // Separator line

//APPEND MENU ITEM($_Menu_FileMenu_s;"Open Explorer...")  //   Mod: DB (02/25/2017)
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"Component_Explorer_Menu")  //   Mod: DB (02/25/2017)

//APPEND MENU ITEM($_Menu_FileMenu_s;"Open Code Analysis...")  //   Mod: DB (02/25/2017)
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"Component_CA_Window_Menu")  //   Mod: DB (02/25/2017)

//APPEND MENU ITEM($_Menu_FileMenu_s;"Quick Launcher...")  //   Mod: DB (02/25/2017)
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"CA_ShowQuickLauncher")  //   Mod: DB (02/25/2017)

//APPEND MENU ITEM($_Menu_FileMenu_s;"Run Unit Tests...")  //   Mod: DB (04/07/2017)
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"UnitTest_RunAll")  //   Mod: DB (04/07/2017)

//APPEND MENU ITEM($_Menu_FileMenu_s;"(-")  // Separator line

//APPEND MENU ITEM($_Menu_FileMenu_s;"Show Release Notes...")
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"Component_DocDialog_Menu")

//APPEND MENU ITEM($_Menu_FileMenu_s;"Show API Documentation...")  // Mod by: Dani Beaubien (06/27/2013)
//SET MENU ITEM METHOD($_Menu_FileMenu_s;-1;"Component_APIDialog_Menu")  // Mod by: Dani Beaubien (06/27/2013)





// # Edit Menu
$_Menu_EditMenu_s:=Create menu:C408

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "Undo")
SET MENU ITEM PROPERTY:C973($_Menu_EditMenu_s; -1; Associated standard action:K56:1; _o_Undo action:K59:16)
SET MENU ITEM SHORTCUT:C423($_Menu_EditMenu_s; -1; "Z"; Command key mask:K16:1)

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "(-")  // Separator line

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "Cut")
SET MENU ITEM PROPERTY:C973($_Menu_EditMenu_s; -1; Associated standard action:K56:1; _o_Cut action:K59:18)
SET MENU ITEM SHORTCUT:C423($_Menu_EditMenu_s; -1; "X"; Command key mask:K16:1)

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "Copy")
SET MENU ITEM PROPERTY:C973($_Menu_EditMenu_s; -1; Associated standard action:K56:1; _o_Copy action:K59:19)
SET MENU ITEM SHORTCUT:C423($_Menu_EditMenu_s; -1; "C"; Command key mask:K16:1)

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "Paste")
SET MENU ITEM PROPERTY:C973($_Menu_EditMenu_s; -1; Associated standard action:K56:1; _o_Paste action:K59:20)
SET MENU ITEM SHORTCUT:C423($_Menu_EditMenu_s; -1; "V"; Command key mask:K16:1)

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "Clear")
SET MENU ITEM PROPERTY:C973($_Menu_EditMenu_s; -1; Associated standard action:K56:1; _o_Clear action:K59:21)

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "Select All")
SET MENU ITEM PROPERTY:C973($_Menu_EditMenu_s; -1; Associated standard action:K56:1; _o_Select all action:K59:22)
SET MENU ITEM SHORTCUT:C423($_Menu_EditMenu_s; -1; "A"; Command key mask:K16:1)

APPEND MENU ITEM:C411($_Menu_EditMenu_s; "(-")  // Separator line
APPEND MENU ITEM:C411($_Menu_EditMenu_s; "Show Clipboard")
SET MENU ITEM PROPERTY:C973($_Menu_EditMenu_s; -1; Associated standard action:K56:1; _o_Show clipboard action:K59:23)
//SET MENU ITEM METHOD($_Menu_EditMenu_s;-1;"_Menu_Preferences")



// # Create the full menu bar
$_Menu_MenuBar_s:=Create menu:C408
//APPEND MENU ITEM($_Menu_MenuBar_s;"File";$_Menu_FileMenu_s)
APPEND MENU ITEM:C411($_Menu_MenuBar_s; "Edit"; $_Menu_EditMenu_s)

SET MENU BAR:C67($_Menu_MenuBar_s)

// # Clean up memory
RELEASE MENU:C978($_Menu_MenuBar_s)
RELEASE MENU:C978($_Menu_FileMenu_s)
RELEASE MENU:C978($_Menu_EditMenu_s)
