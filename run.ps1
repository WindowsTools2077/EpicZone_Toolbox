# EPICZONE TOOLBOX <3 - one-line launcher:  irm https://raw.githubusercontent.com/WindowsTools2077/EpicZone_Toolbox/main/run.ps1 | iex
# Downloads the toolbox to a temp folder, runs it as admin, and deletes the download when the toolbox is closed.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$url = 'https://raw.githubusercontent.com/WindowsTools2077/EpicZone_Toolbox/main/EpicZoneToolbox.ps1'
$dir = Join-Path $env:TEMP ('EpicZoneToolbox_run_' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
$ps1 = Join-Path $dir 'EpicZoneToolbox.ps1'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
try {
    $wc = New-Object Net.WebClient
    $wc.Headers['User-Agent'] = 'EpicZoneToolbox-run'
    $bytes = $wc.DownloadData($url + '?t=' + [DateTime]::UtcNow.Ticks)
    if ($bytes.Length -lt 100000) { throw 'download looks incomplete' }
    [IO.File]::WriteAllBytes($ps1, $bytes)
} catch {
    Write-Host "Download failed: $($_.Exception.Message)"
    Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue
    return
}
# elevated helper (hidden): runs the toolbox, waits until it (and any restart of it) is gone, then deletes the download
$helper = @"
`$ps1 = '$ps1'; `$dir = '$dir'
`$p = Start-Process -FilePath "`$env:windir\System32\WindowsPowerShell\v1.0\powershell.exe" -WindowStyle Hidden -PassThru -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File "' + `$ps1 + '"')
`$p.WaitForExit()
Start-Sleep -Seconds 5
while (@(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue | Where-Object { `$_.CommandLine -like ('*' + `$ps1 + '*') }).Count -gt 0) { Start-Sleep -Seconds 2 }
Remove-Item -LiteralPath `$dir -Recurse -Force -ErrorAction SilentlyContinue
"@
$enc = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($helper))
try {
    Start-Process -FilePath "$env:windir\System32\WindowsPowerShell\v1.0\powershell.exe" -Verb RunAs -WindowStyle Hidden -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -EncodedCommand ' + $enc)
    Write-Host 'EpicZone Toolbox is starting...'
    Start-Sleep -Milliseconds 800
    exit   # close this PowerShell window now; the helper keeps running hidden
} catch {
    Write-Host 'Admin permission was refused, nothing was started.'
    Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue
}
