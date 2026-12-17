$ErrorActionPreference = 'Stop';

$packageName    = 'unity-ios'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64          = 'https://download.unity3d.com/download_unity/d6f3d73be958/TargetSupportInstaller/UnitySetup-iOS-Support-for-Editor-6000.7.1f1.exe'
$checksum64     = '05cb5b8e1291c66ff81d8f31739bc04f55e8719f1b6a6cc0a304e6fea8dabe8b'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'EXE'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
