$token = 'eca013104577819c1bec86a9e887aed6'
$base = 'http://127.0.0.1:5173'
Write-Output '=== ROOT ==='
try {
  $r = Invoke-WebRequest -Uri "$base/" -UseBasicParsing -TimeoutSec 10
  Write-Output ("HTTP " + $r.StatusCode + " len=" + $r.Content.Length)
} catch { Write-Output ("ROOT ERR: " + $_.Exception.Message) }
Write-Output '=== GRAPH (with token) ==='
try {
  $r = Invoke-WebRequest -Uri "$base/knowledge-graph.json?token=$token" -UseBasicParsing -TimeoutSec 10
  $j = $r.Content | ConvertFrom-Json
  Write-Output ("HTTP " + $r.StatusCode + " project=" + $j.project.name + " nodes=" + $j.nodes.Count)
} catch { Write-Output ("GRAPH ERR: " + $_.Exception.Message) }
Write-Output '=== GRAPH (no token, should be 403) ==='
try {
  $r = Invoke-WebRequest -Uri "$base/knowledge-graph.json" -UseBasicParsing -TimeoutSec 10
  Write-Output ("HTTP " + $r.StatusCode)
} catch { Write-Output ("NO-TOKEN HTTP: " + [int]$_.Exception.Response.StatusCode) }
