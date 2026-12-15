@echo off
rem Starts a local web server for the Kerala constituency map and opens it in the browser.
rem Close this window (or press Ctrl+C) to stop the server.
cd /d "%~dp0"
start "" http://localhost:8000/
python -m http.server 8000 --bind 127.0.0.1
