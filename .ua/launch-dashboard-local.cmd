@echo off
cd /d "C:\Users\zhong\.understand-anything-plugin\packages\dashboard"
set "GRAPH_DIR=c:\Users\zhong\git\lobehub"
call "C:\Users\zhong\.understand-anything-plugin\packages\dashboard\node_modules\.bin\vite.cmd" --host 127.0.0.1 > "c:\Users\zhong\git\lobehub\.ua\dashboard-local.log" 2>&1
