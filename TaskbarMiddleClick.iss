#define AppName "TaskbarMiddleClick"
#define AppPublisher "akmkaio"

#if GetEnv("APP_VERSION") != ""
  #define AppVersion GetEnv("APP_VERSION")
#else
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{B9B7E7D6-6A5E-4F55-9B3D-2A14F8D7C601}}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL=https://github.com/akmkaio/TaskbarMiddleClick
AppSupportURL=https://github.com/akmkaio/TaskbarMiddleClick/issues
AppUpdatesURL=https://github.com/akmkaio/TaskbarMiddleClick/releases
DefaultDirName={localappdata}\Programs\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
OutputDir=dist
OutputBaseFilename=TaskbarMiddleClick-Setup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayName={#AppName}
UninstallDisplayIcon={app}\TaskbarMiddleClick.exe
SetupLogging=yes

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "startup"; Description: "Iniciar automaticamente ao entrar no Windows"; GroupDescription: "Preferências:"; Flags: checkedonce
Name: "desktopicon"; Description: "Criar um atalho na área de trabalho"; GroupDescription: "Atalhos adicionais:"

[Files]
Source: "build\TaskbarMiddleClick.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\TaskbarMiddleClick"; Filename: "{app}\TaskbarMiddleClick.exe"; WorkingDir: "{app}"
Name: "{autodesktop}\TaskbarMiddleClick"; Filename: "{app}\TaskbarMiddleClick.exe"; WorkingDir: "{app}"; Tasks: desktopicon
Name: "{userstartup}\TaskbarMiddleClick"; Filename: "{app}\TaskbarMiddleClick.exe"; WorkingDir: "{app}"; Tasks: startup

; Migra a instalação antiga, que podia ficar diretamente na pasta Startup.
[InstallDelete]
Type: files; Name: "{userstartup}\TaskbarMiddleClick.exe"
Type: files; Name: "{userstartup}\TaskbarMiddleClick.lnk"

[Run]
Filename: "{app}\TaskbarMiddleClick.exe"; Description: "Iniciar TaskbarMiddleClick agora"; Flags: postinstall nowait skipifsilent

[Code]
procedure StopTaskbarMiddleClick();
var
  ResultCode: Integer;
begin
  Exec(ExpandConstant('{sys}\taskkill.exe'),
       '/F /T /IM TaskbarMiddleClick.exe',
       '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssInstall then
    StopTaskbarMiddleClick();
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then
    StopTaskbarMiddleClick();
end;
