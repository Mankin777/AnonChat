@echo off
rem Writes SHA256.txt with a checksum for every installer file in this folder.
rem Usage: put this file next to the finished installers and double-click it.
cd /d "%~dp0"
if exist SHA256.txt del SHA256.txt
for %%F in (AnonChat-Setup-Windows.exe AnonChat-Setup-macOS.zip AnonChat-Setup-Linux.run AnonChat.apk) do (
  if exist "%%F" (
    for /f "skip=1 tokens=* delims=" %%H in ('certutil -hashfile "%%F" SHA256 ^| findstr /v "hash CertUtil"') do (
      echo %%H  %%F>> SHA256.txt
    )
  )
)
type SHA256.txt
pause
