#NoTrayIcon

#Region AutoIt3Wrapper directives section
#AutoIt3Wrapper_Icon=icons.ico
#AutoIt3Wrapper_Compression=4
#AutoIt3Wrapper_UseUpx=Y
#EndRegion AutoIt3Wrapper directives section

#Region Includes
#include <core.au3>
#include <GUIConstantsEx.au3>
#include <Misc.au3>
#EndRegion Includes

_Singleton(@ScriptName)

#Region Options
Opt('MustDeclareVars', 1)
Opt('GUICloseOnESC', 0)
Opt('TrayMenuMode', 1)
#EndRegion Options

; Script Start - Add your code below here
If $CmdLine[0] = 0 Then
	GUI()
Else
	Switch $CmdLine[1]
		Case '/trial'
			TrialSilent()
			clearTemp()
		Case Else
			GUI()
	EndSwitch
EndIf

Func GUI()
	#Region ### START Koda GUI section ###
	Local $GUI = GUICreate('IDM Reset Kit v1.2.0', 450, 205, -1, -1)
	GUISetBkColor(0xF5F7FA) ; Light grayish blue background
	GUISetFont(10, 400, 0, "Segoe UI")
	
	; Main Tab Control
	Local $tabMain = GUICtrlCreateTab(15, 15, 420, 175)
	GUICtrlSetFont(-1, 9, 400, 0, "Segoe UI")
	
	; Trial Reset Tab
	Local $tabTrialReset = GUICtrlCreateTabItem('Trial Reset')
	Local $btReset = GUICtrlCreateButton('Reset IDM Trial Now', 125, 60, 200, 45)
	GUICtrlSetFont(-1, 10, 600, 0, "Segoe UI")
	GUICtrlSetCursor(-1, 0)
	Local $cbAutorun = GUICtrlCreateCheckbox('Enable Auto-Reset on Startup', 135, 125, 200, 25)
	GUICtrlSetFont(-1, 9, 400, 0, "Segoe UI")
	
	; Registration Tab
	Local $tabRegister = GUICtrlCreateTabItem('Registration')
	Local $btReg = GUICtrlCreateButton('Register IDM Now', 125, 60, 200, 45)
	GUICtrlSetFont(-1, 10, 600, 0, "Segoe UI")
	GUICtrlSetCursor(-1, 0)
	Local $lbReg = GUICtrlCreateLabel('Note: If IDM is blocked after registration, please try registering again or use Trial Reset.', 35, 125, 380, 40)
	GUICtrlSetFont(-1, 9, 400, 0, "Segoe UI")
	GUICtrlSetColor(-1, 0x6B7280) ; Gray
	
	; Help Tab
	Local $tabHelp = GUICtrlCreateTabItem('Help')
	GUICtrlSetState(-1, $GUI_SHOW)
	Local $lbHelp = GUICtrlCreateLabel('Developer: Anaroul Hasan' & @CRLF & 'Source: J2TEAM (GitHub)' & @CRLF & @CRLF & '• Trial Reset: Reset IDM trial period, fix blocked status' & @CRLF & '• Register: Permanently register IDM with your name', 35, 55, 380, 85)
	GUICtrlSetFont(-1, 9, 400, 0, "Segoe UI")
	Local $btForum = GUICtrlCreateButton('Support Forum', 85, 140, 120, 32)
	GUICtrlSetCursor(-1, 0)
	Local $btUpdate = GUICtrlCreateButton('Check Updates', 245, 140, 120, 32)
	GUICtrlSetCursor(-1, 0)
	
	GUICtrlCreateTabItem('') ; End tabs
	GUICtrlSetState($cbAutorun, $isAuto ? 1 : 4)
	GUISetState(@SW_SHOW)
	#EndRegion ### END Koda GUI section ###


	While 1
		Local $nMsg = GUIGetMsg()
		Switch $nMsg
			Case $GUI_EVENT_CLOSE
				clearTemp()
				GUIDelete($GUI)
				Exit
			Case $btReset
				GUICtrlSetData($btReset, 'Please wait...')
				Trial()
				GUICtrlSetData($btReset, 'Reset IDM Trial Now')
				MsgBox(262144, 'IDM Reset Kit', 'Success! Your IDM trial has been reset for 30 days.')
			Case $cbAutorun
				If GUICtrlRead($cbAutorun) = 1 Then
					GUICtrlSetData($btReset, 'Please wait...')
					Trial()
					autorun('trial')
					GUICtrlSetData($btReset, 'Reset IDM Trial Now')
					MsgBox(262144, 'IDM Reset Kit', 'Auto-reset enabled! IDM trial will reset automatically on startup.')
				Else
					autorun('off')
					MsgBox(262144, 'IDM Reset Kit', 'Auto-reset disabled! IDM trial will not reset automatically.')
				EndIf
			Case $btReg
				Local $Name = InputBox('Register IDM', 'Enter your name or username: ', 'Anaroul Hasan', '', '', '130')
				If @error <> 1 Then
					If StringLen($Name) = 0 Then $Name = 'Anaroul Hasan'
					GUICtrlSetData($btReg, 'Please wait...')
					Register($Name)
					GUICtrlSetState($cbAutorun, 4)
					GUICtrlSetData($btReg, 'Register IDM Now')
					MsgBox(262144, 'IDM Reset Kit', 'Success! IDM has been registered with your name.')
				EndIf
			Case $btForum
				ShellExecute($urlForum)
			Case $btUpdate
				GUICtrlSetData($btUpdate, 'Please wait...')
				If GotUpdate() Then
					Local $Download = (MsgBox(1, 'IDM Reset Kit', 'A new version is available. Download now?') == 1)
					If $Download Then ShellExecute($urlDownload)
				Else
					MsgBox(262144, 'IDM Reset Kit', 'You are using the latest version.')
				EndIf
				GUICtrlSetData($btUpdate, 'Check for Updates')
		EndSwitch
	WEnd
EndFunc   ;==>GUI