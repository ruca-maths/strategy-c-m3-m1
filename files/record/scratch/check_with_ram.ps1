# check_with_ram.ps1 <L-id without hyphen, e.g. L0106> : lemma 検査を走らせ、空き RAM を記録する
param([string]$Id)
function Get-FreeKB { (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory }
$start = Get-FreeKB; $min = $start; $sw = [Diagnostics.Stopwatch]::StartNew()
$log = "record/scratch/$Id-check.log"
$p = Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File .agents/skills/solve/scripts/check-ws.ps1 -Mode lemma -Ns Proj -Id $Id" -NoNewWindow -PassThru -RedirectStandardOutput $log -RedirectStandardError "$log.err"
$null = $p.Handle
while (-not $p.HasExited) { Start-Sleep -Seconds 5; $f = Get-FreeKB; if ($f -lt $min) { $min = $f } }
$end = Get-FreeKB
"exit=$($p.ExitCode) sec=$([math]::Round($sw.Elapsed.TotalSeconds,1)) ram_start=$start ram_min=$min ram_end=$end"
Get-Content $log -Tail 15
