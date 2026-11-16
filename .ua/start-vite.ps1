$ErrorActionPreference = 'Continue'
# 使用真实路径（非 Junction），避免 vite realpath 缓存不一致导致崩溃
$dash = 'C:\Users\zhong\.understand-anything\repo\understand-anything-plugin\packages\dashboard'
$out = 'c:\Users\zhong\git\lobehub\.ua\vite-out.log'
$err = 'c:\Users\zhong\git\lobehub\.ua\vite-err.log'
$env:GRAPH_DIR = 'c:\Users\zhong\git\lobehub'
# 清理 vite 依赖预构建缓存
$cacheDir = Join-Path $dash 'node_modules\.vite'
if (Test-Path $cacheDir) { Remove-Item -Recurse -Force $cacheDir -ErrorAction SilentlyContinue }
$vite = Join-Path $dash 'node_modules\.bin\vite.cmd'
$proc = Start-Process -FilePath $vite -ArgumentList @('--host','127.0.0.1','--force') -WorkingDirectory $dash -RedirectStandardOutput $out -RedirectStandardError $err -WindowStyle Hidden -PassThru
Write-Output ('VITE_PID=' + $proc.Id)
