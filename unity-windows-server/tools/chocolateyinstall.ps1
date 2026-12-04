$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-Windows-Server-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = '0bb20acde70e7777d0291b068c95389c679282ac68ae2224de7c9fb5b7983022'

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
