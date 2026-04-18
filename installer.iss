[Setup]
AppName=PreventShutdown
AppVersion=1.0
AppPublisher=yh
DefaultDirName={autopf}\PreventShutdown
DefaultGroupName=PreventShutdown
PrivilegesRequired=admin
OutputDir=Output
OutputBaseFilename=PreventShutdown-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64

[Files]
Source: "src\prevent-shutdown.ps1"; DestDir: "{app}"
Source: "src\_run-start.bat";       DestDir: "{app}"
Source: "src\_run-stop.bat";        DestDir: "{app}"

[Icons]
Name: "{group}\Start Prevention"; Filename: "{app}\_run-start.bat"; IconFilename: "{sys}\shell32.dll"; IconIndex: 77
Name: "{group}\Stop Prevention";  Filename: "{app}\_run-stop.bat";  IconFilename: "{sys}\shell32.dll"; IconIndex: 131
Name: "{group}\Uninstall";        Filename: "{uninstallexe}"
Name: "{commondesktop}\Prevent Shutdown Start"; Filename: "{app}\_run-start.bat"
Name: "{commondesktop}\Prevent Shutdown Stop";  Filename: "{app}\_run-stop.bat"

[Run]
Filename: "schtasks"; Parameters: "/Create /TN ""PreventShutdown_Start"" /TR ""\""{app}\_run-start.bat\"""" /SC ONCE /ST 00:00 /SD 01/01/2020 /RL HIGHEST /F"; Flags: runhidden
Filename: "schtasks"; Parameters: "/Create /TN ""PreventShutdown_Stop""  /TR ""\""{app}\_run-stop.bat\"""" /SC ONCE /ST 00:00 /SD 01/01/2020 /RL HIGHEST /F"; Flags: runhidden

[UninstallRun]
Filename: "schtasks"; Parameters: "/Delete /TN ""PreventShutdown_Start"" /F"; Flags: runhidden
Filename: "schtasks"; Parameters: "/Delete /TN ""PreventShutdown_Stop""  /F"; Flags: runhidden
