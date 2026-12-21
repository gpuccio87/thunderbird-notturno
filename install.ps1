# Installa il tema "Notturno" nel profilo predefinito di Thunderbird.
# Uso: chiudi Thunderbird, poi tasto destro su questo file > "Esegui con PowerShell".
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$tb = Join-Path $env:APPDATA "Thunderbird"
$ini = Get-Content (Join-Path $tb "profiles.ini")
$rel = ($ini | Where-Object { $_ -match '^Default=Profiles/' } | Select-Object -First 1) -replace '^Default=',''
if (-not $rel) { $rel = ($ini | Where-Object { $_ -match '^Path=' } | Select-Object -First 1) -replace '^Path=','' }
$prof = Join-Path $tb ($rel -replace '/','\')
Write-Host "Profilo: $prof"
if (Get-Process thunderbird -ErrorAction SilentlyContinue) { Write-Host "Chiudi Thunderbird e riprova."; Read-Host "Invio per uscire"; exit 1 }
New-Item -ItemType Directory -Force (Join-Path $prof "chrome") | Out-Null
$css = Join-Path $prof "chrome\userChrome.css"
if (Test-Path $css) { Copy-Item $css "$css.bak" -Force }
Copy-Item (Join-Path $here "chrome\userChrome.css") $css -Force
$userjs = Join-Path $prof "user.js"
$line = 'user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);'
if (-not (Test-Path $userjs) -or -not (Select-String -Path $userjs -SimpleMatch $line -Quiet)) { Add-Content $userjs $line }
Write-Host "Fatto. Ora apri Thunderbird e installa 'Notturno.xpi' da Componenti aggiuntivi e temi > ingranaggio > Installa da file."
Read-Host "Invio per uscire"
