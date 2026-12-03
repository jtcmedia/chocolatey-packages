$ErrorActionPreference = 'Stop'

$url64      = 'https://www.selur.de/files/hybrid_downloads/Hybrid_2026.12.02.1_SETUP.exe'
$checksum64 = 'afb18e418bff0c87d1a923fed60b9ca172fded7e8ba69a4edccaf9bf4971ad8a'

$packageArgs = @{
  PackageName            = $env:ChocolateyPackageName
  fileType               = 'EXE'
  Url64bit               = $url64
  Checksum64             = $checksum64
  ChecksumType64         = 'sha256'
  softwareName           = 'Hybrid*'
  silentArgs             = '/VERYSILENT'
  validExitCodes         = @(0)
}

Install-ChocolateyPackage @packageArgs

$pp = Get-PackageParameters
if (-Not $pp.NoDesktopIcon) {
  $desktopPath = [Environment]::GetFolderPath("Desktop")
  Install-ChocolateyShortcut `
    -ShortcutFilePath "$desktopPath\hybrid.lnk" `
    -TargetPath "$env:ProgramFiles\Hybrid\Hybrid.exe"
}
