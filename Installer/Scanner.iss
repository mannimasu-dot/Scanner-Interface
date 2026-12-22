; Inno-Setup-Skript für Scanner-Interface (x64-Installationspaket).
; Voraussetzung: Scripts\Build.ps1 -Configuration Release wurde ausgeführt.
; Aufruf vom Repository-Stamm aus: ISCC.exe Installer\Scanner.iss
; Die Version kann beim Aufruf überschrieben werden: ISCC.exe /DMyAppVersion=1.2.0 Installer\Scanner.iss

#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif
#define MyAppName "Scanner-Interface"
#define MyAppPublisher "MASU"
#define MyAppExe "Scanner.exe"
#define BuildDir "..\artifacts\Release\x64"
#define TessDir "..\artifacts\Release\x64\tesseract"

[Setup]
AppId={{6F1D2B8E-3A4C-4E5F-9B7A-2C8D1E0F4A93}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=..\artifacts\setup
OutputBaseFilename=Scanner-Setup-x64-{#MyAppVersion}
SetupIconFile=..\Assets\OriginalApp.ico
UninstallDisplayIcon={app}\{#MyAppExe}
Compression=lzma2/max
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog
CloseApplications=yes
WizardStyle=modern

[Languages]
Name: "german"; MessagesFile: "compiler:Languages\German.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#BuildDir}\{#MyAppExe}"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#BuildDir}\TwainHost.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#BuildDir}\Hilfe.html"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\ThirdParty\NOTICE.md"; DestDir: "{app}\ThirdParty"; Flags: ignoreversion
Source: "..\ThirdParty\zlib\LICENSE"; DestDir: "{app}\ThirdParty\zlib"; Flags: ignoreversion
Source: "..\ThirdParty\tesseract\LICENSE"; DestDir: "{app}\ThirdParty\tesseract"; Flags: ignoreversion
; OCR-Laufzeit: explizite Liste aus der Abhängigkeitskette von tesseract.exe (ohne Trainingswerkzeuge, Java-Dateien und ICU).
; Bei einem Tesseract-Upgrade die Liste mit dumpbin /dependents prüfen.
Source: "{#TessDir}\tesseract.exe"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libarchive-13.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libb2-1.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libbrotlicommon.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libbrotlidec.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libbz2-1.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libcurl-4.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libdeflate.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libexpat-1.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libgcc_s_seh-1.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libgif-7.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libiconv-2.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libidn2-0.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libintl-8.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libjbig-0.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libjpeg-8.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libleptonica-6.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libLerc.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\liblz4.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\liblzma-5.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libopenjp2-7.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libpng16-16.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libpsl-5.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libsharpyuv-0.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libssh2-1.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libstdc++-6.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libtesseract-5.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libtiff-6.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libunistring-5.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libwebp-7.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libwebpmux-3.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libwinpthread-1.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\libzstd.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\zlib1.dll"; DestDir: "{app}\tesseract"; Flags: ignoreversion
Source: "{#TessDir}\tessdata\deu.traineddata"; DestDir: "{app}\tesseract\tessdata"; Flags: ignoreversion
Source: "{#TessDir}\tessdata\eng.traineddata"; DestDir: "{app}\tesseract\tessdata"; Flags: ignoreversion
Source: "{#TessDir}\doc\*"; DestDir: "{app}\tesseract\doc"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"; WorkingDir: "{app}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExe}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; WorkingDir: "{app}"; Flags: nowait postinstall skipifsilent
