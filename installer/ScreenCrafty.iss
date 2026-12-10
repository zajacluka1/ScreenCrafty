#ifndef ReleaseDir
  #define ReleaseDir "..\dist"
#endif
#define AppVersion GetVersionNumbersString(ReleaseDir + "\ScreenCrafty.exe")

[Setup]
AppId={{A90E6F2B-3C41-4D8A-8E75-B2C4E9D1F603}
AppName=ScreenCrafty
AppVersion={#AppVersion}
AppVerName=ScreenCrafty {#AppVersion}
DefaultDirName={localappdata}\Programs\ScreenCrafty
DefaultGroupName=ScreenCrafty
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.19041
UninstallDisplayIcon={app}\ScreenCrafty.exe
SetupIconFile=..\assets\screencrafty.ico
WizardStyle=modern
WizardImageFile=wizard-large.bmp,wizard-large-2x.bmp
WizardSmallImageFile=wizard-small.bmp,wizard-small-2x.bmp
DisableWelcomePage=no
Compression=lzma2
SolidCompression=yes
OutputDir={#ReleaseDir}
OutputBaseFilename=ScreenCrafty-Setup
; Makes Setup tell Windows to refresh its icon cache, so an updated icon shows on the taskbar and Start menu straight away.
ChangesAssociations=yes
CloseApplications=no
RestartApplications=no
UninstallDisplayName=ScreenCrafty
VersionInfoVersion={#AppVersion}

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"; Flags: unchecked

[Files]
Source: "{#ReleaseDir}\ScreenCrafty.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\QUICKSTART.md"; DestDir: "{app}"; DestName: "README.md"; Flags: ignoreversion
Source: "{#ReleaseDir}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#ReleaseDir}\THIRD-PARTY-NOTICES.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#ReleaseDir}\licenses\*.txt"; DestDir: "{app}\licenses"; Flags: ignoreversion

[Icons]
Name: "{group}\ScreenCrafty"; Filename: "{app}\ScreenCrafty.exe"; WorkingDir: "{app}"
Name: "{userdesktop}\ScreenCrafty"; Filename: "{app}\ScreenCrafty.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\ScreenCrafty.exe"; Description: "Open ScreenCrafty"; Flags: nowait postinstall skipifsilent unchecked

[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  Command: String;
begin
  if CurUninstallStep = usUninstall then
    if RegQueryStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'ScreenCrafty', Command) then
      if CompareText(Command, '"' + ExpandConstant('{app}\ScreenCrafty.exe') + '" --tray') = 0 then
        RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'ScreenCrafty');
end;

procedure InitializeWizard();
begin
  WizardForm.WelcomeLabel2.Caption := 'Capture, annotate, and share screenshots with ScreenCrafty.' + #13#10 + #13#10 +
    'Before updating, choose Quit ScreenCrafty from the system tray so your current screenshot is saved.';
end;
