@echo off
setlocal
set "PLUGIN_DIR=%~dp0"
if "%PLUGIN_DIR:~-1%"=="\" set "PLUGIN_DIR=%PLUGIN_DIR:~0,-1%"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$dir = $env:PLUGIN_DIR;" ^
  "$assets = @{};" ^
  "$cssPath = Join-Path $dir 'theme.css';" ^
  "if (Test-Path $cssPath) { $assets['theme.css'] = [System.IO.File]::ReadAllText($cssPath, [System.Text.Encoding]::UTF8) };" ^
  "$exts = @('.png','.jpg','.jpeg','.webp','.gif');" ^
  "Get-ChildItem -Path $dir -File | Where-Object { $exts -contains $_.Extension.ToLowerInvariant() } | ForEach-Object {" ^
  "  $ext = $_.Extension.ToLowerInvariant().TrimStart('.');" ^
  "  if ($ext -eq 'jpg') { $ext = 'jpeg' };" ^
  "  $b64 = [System.Convert]::ToBase64String([System.IO.File]::ReadAllBytes($_.FullName));" ^
  "  $assets[$_.Name] = 'data:image/' + $ext + ';base64,' + $b64;" ^
  "};" ^
  "$json = ($assets | ConvertTo-Json -Compress);" ^
  "$idxPath = Join-Path $dir 'index.js';" ^
  "$js = [System.IO.File]::ReadAllText($idxPath, [System.Text.Encoding]::UTF8);" ^
  "$startTag = '/*__XMAS_ASSETS_START__*/';" ^
  "$endTag = '/*__XMAS_ASSETS_END__*/';" ^
  "$s = $js.IndexOf($startTag); $e = $js.IndexOf($endTag);" ^
  "if ($s -lt 0 -or $e -lt 0 -or $e -le $s) { throw 'Asset marker not found in index.js' };" ^
  "$newBlock = $startTag + \"`n  var BUNDLED_ASSETS = \" + $json + \";`n  \" + $endTag;" ^
  "$updated = $js.Substring(0, $s) + $newBlock + $js.Substring($e + $endTag.Length);" ^
  "[System.IO.File]::WriteAllText($idxPath, $updated, [System.Text.UTF8Encoding]::new($false));" ^
  "$names = ($assets.Keys | Sort-Object) -join ', ';" ^
  "Write-Output ('Done! ' + $assets.Count + ' file(s) bundled (' + $names + '). Press Ctrl+R in Antigravity!')"

if errorlevel 1 (
  echo An error occurred while bundling assets.
  if /I not "%~1"=="--nopause" pause
  exit /b 1
)

if /I not "%~1"=="--nopause" pause
