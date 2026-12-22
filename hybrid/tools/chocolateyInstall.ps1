$ErrorActionPreference = 'Stop'

$url64      = 'https://www.selur.de/files/hybrid_downloads/Hybrid_2026.12.22.1_SETUP.exe'
$checksum64 = 'f4b95ef6144da33c68dfc00f395a65e2ea7af2cfdd57e1cce6e46b229bc6e923'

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
