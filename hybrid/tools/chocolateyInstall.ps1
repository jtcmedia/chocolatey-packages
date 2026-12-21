$ErrorActionPreference = 'Stop'

$url64      = 'https://www.selur.de/files/hybrid_downloads/Hybrid_2026.12.21.1_SETUP.exe'
$checksum64 = 'd48f835eed8966e5475701702105f8bb318cdfb6b4307f59a70f4d53e059ede2'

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
