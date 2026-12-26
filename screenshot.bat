@echo off
rem Usage: screenshot.bat <video file>   - or drag and drop a video onto this file
rem Saves the first frame as <video>_first_frame.png next to the video.
setlocal
set "HERE=%~dp0"
if not exist "%HERE%py\python.exe" (
    echo Portable Python not found. Run setup.bat once on a PC with internet first.
    pause
    exit /b 1
)
"%HERE%py\python.exe" "%HERE%screenshot.py" %*
set RC=%ERRORLEVEL%
rem keep the window open when started by double-click / drag and drop
rem (quotes are stripped before parsing, so special characters in file names stay plain text)
set "CL=%cmdcmdline:"=%"
if /i not "%CL:/c =%"=="%CL%" pause
exit /b %RC%
