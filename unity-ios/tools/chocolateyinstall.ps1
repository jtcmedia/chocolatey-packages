$ErrorActionPreference = 'Stop';

$packageName    = 'unity-ios'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-iOS-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = '2cb987a3645ae02b29cc83ebd27866329831096affad726b5e9d4400d6a63f95'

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
