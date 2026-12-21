# Notturno per Thunderbird - installazione su Windows
# Uso: chiudi Thunderbird, poi tasto destro su questo file > "Esegui con PowerShell".
# Cosa fa (tutto nel profilo predefinito di Thunderbird, con copia di sicurezza):
#  1. copia chrome\userChrome.css nella cartella chrome del profilo;
#  2. attiva userChrome.css (user.js);
#  3. imposta vista a schede, disposizione verticale, solo nomi senza indirizzo,
#     e per le cartelle nuove: messaggi con la stella in cima, raggruppati.
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$tb = Join-Path $env:APPDATA "Thunderbird"
$iniPath = Join-Path $tb "profiles.ini"
if (-not (Test-Path $iniPath)) { Write-Host "Thunderbird non trovato: aprilo almeno una volta e riprova."; Read-Host "Invio per uscire"; exit 1 }
$ini = Get-Content $iniPath
# Profilo predefinito: prima la riga Default= della sezione [Install...], poi il primo Path=
$rel = ($ini | Where-Object { $_ -match '^Default=Profiles/' } | Select-Object -First 1) -replace '^Default=',''
if (-not $rel) { $rel = ($ini | Where-Object { $_ -match '^Path=' } | Select-Object -First 1) -replace '^Path=','' }
$prof = Join-Path $tb ($rel -replace '/','\')
Write-Host "Profilo: $prof"
if (Get-Process thunderbird -ErrorAction SilentlyContinue) { Write-Host "Chiudi Thunderbird e riprova."; Read-Host "Invio per uscire"; exit 1 }
$stamp = Get-Date -Format "yyyyMMdd-HHmm"

# 1. userChrome.css
New-Item -ItemType Directory -Force (Join-Path $prof "chrome") | Out-Null
$css = Join-Path $prof "chrome\userChrome.css"
if (Test-Path $css) { Copy-Item $css "$css.bak-$stamp" -Force }
Copy-Item (Join-Path $here "chrome\userChrome.css") $css -Force

# 2. attivazione di userChrome.css
$userjs = Join-Path $prof "user.js"
$line = 'user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);'
if (-not (Test-Path $userjs) -or -not (Select-String -Path $userjs -SimpleMatch $line -Quiet)) { Add-Content $userjs $line }

# 3. impostazioni (scritte una volta in prefs.js: restano modificabili da Thunderbird)
$prefs = Join-Path $prof "prefs.js"
if (Test-Path $prefs) { Copy-Item $prefs "$prefs.bak-$stamp" -Force }
$nuove = @(
  'user_pref("mail.threadpane.listview", 0);',
  'user_pref("mail.pane_config.dynamic", 2);',
  'user_pref("mail.addressDisplayFormat", 2);',
  'user_pref("mailnews.default_sort_type", 26);',
  'user_pref("mailnews.default_sort_order", 1);',
  'user_pref("mailnews.default_view_flags", 4);'
)
Add-Content $prefs $nuove

Write-Host ""
Write-Host "Fatto. Ora:"
Write-Host " - apri Thunderbird > Componenti aggiuntivi e temi > ingranaggio > Installa componente aggiuntivo da file > Notturno.xpi"
Write-Host " - per le cartelle che esistono gia' vedi LEGGIMI (ordinamento con la stella in cima)."
Read-Host "Invio per uscire"
