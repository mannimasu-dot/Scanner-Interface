# Scanner

Eigenständiger Windows-Dokumentarbeitsplatz in C++20 mit TWAIN als primärer Scanneranbindung.

## Fertige Windows-Version herunterladen

Der Workflow **Windows build** baut bei Pushes auf `master` und bei Pull Requests eine geprüfte x64-Version. Das ZIP enthält `Scanner.exe`, den erforderlichen x86-TWAIN-Hilfsprozess `TwainHost.exe`, `Hilfe.html` und die erforderlichen Lizenzhinweise. Die Release-Binaries enthalten die C++-Runtime statisch.

1. Im Repository **Actions → Windows build** öffnen und den neuesten erfolgreichen Lauf auswählen.
2. Unter **Artifacts** das ZIP **Scanner-Windows-x64** herunterladen und entpacken.
3. `Scanner.exe` starten. Für den Scanbetrieb muss ein passender Windows-TWAIN-Scannertreiber installiert sein.

Bei einem auf `v` beginnenden Versions-Tag veröffentlicht derselbe Workflow das ZIP zusätzlich als dauerhaften Download unter **Releases**. Das ZIP enthält keine Tesseract-Laufzeit; OCR benötigt dann eine separat installierte Tesseract-Laufzeit. Die übrigen Funktionen benötigen sie nicht.

## Aus dem Quellcode bauen

Visual Studio mit C++-Desktopentwicklung, Windows SDK und MSVC-Toolset v145 werden benötigt. Vom Repository-Stamm aus:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Scripts\Build.ps1 -Configuration Release
```

Aus diesen Release-Binaries entsteht mit Inno Setup 6 ein Installationsprogramm (`artifacts\setup\Scanner-Setup-x64-<Version>.exe`), das Programm, `TwainHost.exe`, Hilfe, Lizenzhinweise und die OCR-Laufzeit (`tesseract\`, aus `artifacts\Release\x64\tesseract`) installiert, Startmenü-Eintrag und Deinstallation anlegt. Der Build muss die Tesseract-Laufzeit dafür bereits kopiert haben, sonst bricht ISCC mit einem fehlenden Quelldatei-Fehler ab:

```powershell
ISCC.exe .\Installer\Scanner.iss
```

`ISCC.exe` ist der Inno-Setup-Compiler; er muss im `PATH` liegen oder mit vollem Pfad aufgerufen werden.

Das vollständige Build- und Testverfahren sowie die Programmhinweise stehen in [Docs/README.md](Docs/README.md).