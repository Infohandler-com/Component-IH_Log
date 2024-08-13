
C_TEXT:C284(TextVar)
C_LONGINT:C283(WP_Cache_count)

Case of 
	: (Form event code:C388=On Load:K2:1)
		Form:C1466.numLogsStr:=""
		LogDisplay__SetupMenuBar
		
		// Setup the tab control
		ARRAY TEXT:C222(at_LogNameTabControl; 0)
		ARRAY TEXT:C222(at_LogNameContent; 0)
		APPEND TO ARRAY:C911(at_LogNameTabControl; "AppLog")
		APPEND TO ARRAY:C911(at_LogNameContent; "")
		at_LogNameTabControl:=1
		LogDisplay__RefreshLogCountStr
		
		SET TIMER:C645(60*60)  // Every minute, flushed any logged items
		
		
		
	: (Form event code:C388=On Activate:K2:9)
		LogDisplay__SetupMenuBar
		
		
	: (Form event code:C388=On Outside Call:K2:11)
		If (Log_isWorkerShutdown)
			CANCEL:C270
		End if 
		
		
	: (Form event code:C388=On Unload:K2:2)
		LogConfig__SetAppLog_WinRef(0)  // clear the window
		
		
	: (Form event code:C388=On Timer:K2:25)
		If (WP_Cache_count>0)
			WP_Cache_count:=0
			Log_FlushCache
		End if 
End case 
