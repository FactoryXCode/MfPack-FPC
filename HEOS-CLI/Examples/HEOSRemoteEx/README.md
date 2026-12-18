# HEOS Remote Ex for FPC/Lazarus

This is the maintained FPC port of FactoryX HEOSRemoteEx 1.1.2. Open HEOSRemoteEx.lpi in Lazarus or run the following from the HEOS-CLI root:

    .\Build.ps1 -Targets HEOSRemoteEx

The helper writes MfPack/build/heos-cli/HEOSRemoteEx/HEOSRemoteEx.exe. The IDE project uses that same output directory. Use FPC 3.2.2 and Lazarus 4.8 on Windows x64.

The port includes receiver-confirmed Dynamic EQ and Dynamic Volume (Off, Light, Medium, Heavy), bounded read-only recovery after uncertain writes, standby/Direct-mode restrictions, and saved Audyssey choices for each receiver/input. Preferences are stored in the existing Receiver.ini; rejected writes do not replace saved choices.

Playback and HTTP diagnostics are written as UTF-8 session logs beneath Logs beside the executable. At 1,000 memo lines, the memo is saved to a separate snapshot before it is cleared. Failed logging retains the memo contents.

Existing custom Lazarus buttons, trackbars, form resources, radio workers, playlist database and compatibility adapters are retained. The new Audyssey controls are declared in MainForm.lfm inside the settings panel. Shared helpers use the reference Heos.Playback, Heos.AudioServer, AVR.Transport and related unit names in Source/AVR/Source. Playlist helpers are in Playlists; RDJ-derived units are in RDJ. The source reference is HEOSRemoteEx; HEOSRemote2 is retired.

Install the local design packages described in [the root README](../../README.md) before opening custom controls in the designer. Runtime builds register these controls automatically. Run Deploy-Runtime.ps1 to place the bundled sqlite3.dll beside IDE-built executables; Build.ps1 deploys it automatically for command-line builds.

    .\Test.ps1 -PythonPath C:\path\to\python.exe

Tests use isolated profiles and localhost simulators. --smoke loads the application form and shuts down without showing it or starting receiver discovery. Ordinary startup retains receiver discovery and saved settings behavior. Receiver hardware, microphone/loopback capture and live broadcasts are outside the automated suite.
