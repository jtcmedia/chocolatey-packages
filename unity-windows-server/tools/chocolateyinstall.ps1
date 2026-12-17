$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/d6f3d73be958/TargetSupportInstaller/UnitySetup-Windows-Server-Support-for-Editor-6000.7.1f1.exe'
$checksum64     = 'ce4f2fd838d37dd8fc7b9a8256e607c9514ce9f2c43bb39c8d5777f38bcf136c'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
