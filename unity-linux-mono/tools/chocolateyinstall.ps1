$ErrorActionPreference = 'Stop';

$packageName    = $env:ChocolateyPackageName
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64          = 'https://download.unity3d.com/download_unity/d6f3d73be958/TargetSupportInstaller/UnitySetup-Linux-Mono-Support-for-Editor-6000.7.1f1.exe'
$checksum64     = 'cb82e216257e5ff06fb31e4d4ef2faaab644855447c51549d6b67b5be0275f63'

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
