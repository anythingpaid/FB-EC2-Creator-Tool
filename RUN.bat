@echo off
REM FB-EC2-Creator-Tool - launcher.
REM Downloads FB-EC2-Creator.zip from the GitHub Release on first run,
REM extracts it, then runs the .exe. After that the program is already
REM here, so every next run launches instantly with no download and no
REM extraction. Browsers the tool downloads stay in its folder too.
setlocal
cd /d "%~dp0"

if not exist "FB-EC2-Creator\FB-EC2-Creator.exe" (
  echo [launcher] Downloading FB-EC2-Creator ...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://github.com/anythingpaid/FB-EC2-Creator-Tool/releases/download/v3.0.6/FB-EC2-Creator.zip' -OutFile 'FB-EC2-Creator.zip'"
  if errorlevel 1 (
    echo [launcher] ERROR: Download failed. Check your internet connection and try again.
    exit /b 1
  )
  echo [launcher] Extracting ...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Expand-Archive -Path 'FB-EC2-Creator.zip' -DestinationPath 'FB-EC2-Creator' -Force"
  if errorlevel 1 (
    echo [launcher] ERROR: Extract failed. Delete FB-EC2-Creator.zip and try again.
    exit /b 1
  )
  del "FB-EC2-Creator.zip"
)

"FB-EC2-Creator\FB-EC2-Creator.exe"
endlocal
