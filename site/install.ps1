# Installs Prism on Windows 10 or 11:  irm https://helloodokai.github.io/prism/install.ps1 | iex
# It downloads the latest release from GitHub into your own folders (no admin), adds a Start menu entry and opens it.
$ErrorActionPreference = 'Stop'
$dir = Join-Path $env:LOCALAPPDATA 'Programs\Prism'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$exe = Join-Path $dir 'Prism.exe'
Write-Host '  Downloading Prism for Windows...'
Invoke-WebRequest -UseBasicParsing 'https://github.com/helloodokai/prism/releases/latest/download/Prism.exe' -OutFile $exe
$menu = Join-Path ([Environment]::GetFolderPath('Programs')) 'Prism.lnk'
$link = (New-Object -ComObject WScript.Shell).CreateShortcut($menu)
$link.TargetPath = $exe; $link.WorkingDirectory = $dir; $link.Save()
Write-Host "  Installed in $dir, with a Start menu entry."
Start-Process $exe
