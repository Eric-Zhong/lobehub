Write-Output "=== LISTENING PORTS 5173-5180 ==="
Get-NetTCPConnection -State Listen | Where-Object { $_.LocalPort -ge 5173 -and $_.LocalPort -le 5180 } | ForEach-Object {
  $proc = Get-CimInstance Win32_Process -Filter ("ProcessId=" + $_.OwningProcess)
  Write-Output ("PORT " + $_.LocalPort + " PID " + $_.OwningProcess + " => " + $proc.CommandLine)
}
Write-Output "=== VITE/DASHBOARD NODE PROCS ==="
Get-CimInstance Win32_Process -Filter "Name='node.exe'" | Where-Object { $_.CommandLine -match 'vite|dashboard|understand|viewer|5173|5174' } | ForEach-Object {
  Write-Output ("PID " + $_.ProcessId + " => " + $_.CommandLine)
}
