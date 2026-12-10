# How to publish a new version (do these in order)

1. **Set the version.** In the client's `AppVersion.h` change ANONCHAT_CLIENT_VERSION (for example "1.0.1").
   Also update <Version> in installer/config/config.xml and package.xml. Rebuild the client in Release mode.
2. **Build the installer** with build_installer_windows.bat (and the Mac / Linux script on those systems).
3. **Name the files exactly like this** (the names never change, so the "latest" links never break):
   - AnonChat-Setup-Windows.exe
   - AnonChat-Setup-macOS.zip
   - AnonChat-Setup-Linux.run
   - AnonChat.apk
4. **Make the checksums.** Run tools\make-checksums.bat on the folder holding the files. It writes SHA256.txt.
5. **Create the release on GitHub.** Releases -> Draft a new release -> Tag "v1.0.1" -> title "AnonChat 1.0.1".
   Attach the files and SHA256.txt, write what changed, click Publish release.
6. **Check the link opens the download:**
   https://github.com/Mankin777/AnonChat/releases/latest/download/AnonChat-Setup-Windows.exe
7. **Only now announce it to users.** On the server console:
   setversion 1.0.1 https://github.com/Mankin777/AnonChat/releases/latest/download/AnonChat-Setup-Windows.exe at 2026-12-20 21:00
   (publish first, announce second - never the other way round).

Never attach server_config.json, google_oauth.json, server.crt, keys or database files to a release.
