param(
    [ValidateSet('/', '/karyawan', '/karyawan-lambat', '/jam')]
    [string]$Route = '/'
)

$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $PSScriptRoot
$sdkRoot = 'C:\Users\ACER\AppData\Local\Android\sdk'
$platformTools = Join-Path $sdkRoot 'platform-tools'
$adb = Join-Path $platformTools 'adb.exe'
$flutter = 'C:\flutter\bin\flutter.bat'
$deviceId = '10DF8T03C2001AM'

foreach ($requiredFile in @($adb, $flutter)) {
    if (-not (Test-Path -LiteralPath $requiredFile)) {
        throw "File tidak ditemukan: $requiredFile"
    }
}

$env:ANDROID_HOME = $sdkRoot
$env:ANDROID_SDK_ROOT = $sdkRoot
$env:HOME = $env:USERPROFILE
$env:HOMEDRIVE = [System.IO.Path]::GetPathRoot($env:USERPROFILE).TrimEnd('\')
$env:HOMEPATH = $env:USERPROFILE.Substring($env:HOMEDRIVE.Length)
$env:ANDROID_USER_HOME = Join-Path $env:USERPROFILE '.android'
$env:Path = "$platformTools;C:\Program Files\Git\cmd;C:\flutter\bin;$env:Path"

Write-Host "Android SDK: $sdkRoot"
Write-Host "Memeriksa perangkat $deviceId..."
& $adb start-server
if ($LASTEXITCODE -ne 0) { throw 'ADB gagal dijalankan.' }

$deviceList = & $adb devices
if (-not ($deviceList | Select-String -Pattern "^$deviceId\s+device$")) {
    & $adb devices -l
    throw "Perangkat $deviceId belum terhubung atau belum mengizinkan USB debugging."
}

Push-Location $projectRoot
try {
    & $flutter run --profile -d $deviceId "--route=$Route"
    if ($LASTEXITCODE -ne 0) { throw "flutter run gagal dengan exit code $LASTEXITCODE." }
}
finally {
    Pop-Location
}
