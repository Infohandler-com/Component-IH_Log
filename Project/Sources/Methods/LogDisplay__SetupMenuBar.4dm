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

var $_Menu_MenuBar_s; $_Menu_FileMenu_s; $_Menu_EditMenu_s : Text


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


// # Create the full menu bar
$_Menu_MenuBar_s:=Create menu:C408
APPEND MENU ITEM:C411($_Menu_MenuBar_s; "Edit"; $_Menu_EditMenu_s)

SET MENU BAR:C67($_Menu_MenuBar_s)

// # Clean up memory
RELEASE MENU:C978($_Menu_MenuBar_s)
RELEASE MENU:C978($_Menu_FileMenu_s)
RELEASE MENU:C978($_Menu_EditMenu_s)
