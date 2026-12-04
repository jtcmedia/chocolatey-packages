$ErrorActionPreference = 'Stop';

$packageName    = 'unity-appletv'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-AppleTV-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = '77331831b096488a48d0eeda613277ddb3f8499559604fa42ef8660f5e030386'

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
