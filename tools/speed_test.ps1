# speed_test.ps1 - how long Windows takes for small things: a program start, listing a folder, opening one in Explorer.
# Run it through speed_test.sh. Explorer windows it opens are closed again. Prints "what<TAB>milliseconds" lines.
param([string]$wsl = '\\wsl.localhost\Ubuntu\home\igame3d\projects\LIB_DEV')
$ErrorActionPreference = 'SilentlyContinue'
function T($what, [scriptblock]$do) { $w = [Diagnostics.Stopwatch]::StartNew(); $r = & $do; "$what`t$($w.ElapsedMilliseconds)$(if ($r) {"`t$r"})" }
$run = (Get-Process | Where-Object { $_.Name -match 'PriorityTube|ProjectMap|OXT-Beyond|LiveCode|xt3d|Vibecode3D|raylib|Script_Launcher|GAME_Browser|Game_Player|Status_Browser' } | ForEach-Object Name | Sort-Object -Unique) -join ','
"open programs`t0`t$run"
$o = Get-CimInstance Win32_OperatingSystem; $pf = Get-CimInstance Win32_PageFileUsage | Measure-Object CurrentUsage -Sum
$vm = (Get-Process | Where-Object { $_.Name -like "vmmem*" } | Measure-Object WorkingSet64 -Sum).Sum
"memory in MB, not ms: free in Windows`t$([int]($o.FreePhysicalMemory/1KB))"
"memory in MB, not ms: taken by WSL (vmmem)`t$([int]($vm/1MB))"
"memory in MB, not ms: page file in use`t$([int]$pf.Sum)"
1..3 | ForEach-Object { T "start a program ($_)" { cmd.exe /c ver > $null } }
T 'list a Windows folder' { [void][IO.Directory]::GetFileSystemEntries('C:\Windows') }
T 'list the WSL folder' { [void][IO.Directory]::GetFileSystemEntries($wsl) }
$sh = New-Object -ComObject Shell.Application
foreach ($p in @('C:\Users\Public', $wsl, 'C:\Users\Public', $wsl)) {
   T "Explorer opens $p" {
      $had = @($sh.Windows() | ForEach-Object HWND)
      $sh.Open($p)
      $end = (Get-Date).AddSeconds(60); $new = $null
      while (-not $new -and (Get-Date) -lt $end) {
         Start-Sleep -Milliseconds 50
         $new = $sh.Windows() | Where-Object { $had -notcontains $_.HWND -and $_.ReadyState -eq 4 -and $_.Document.Folder.Self.Path -eq $p } | Select-Object -First 1
      }
      if ($new) { $new.Quit() } else { 'NOT OPEN AFTER 60 s' }
   }
}
