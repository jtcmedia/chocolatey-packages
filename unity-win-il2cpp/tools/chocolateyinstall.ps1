$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-Windows-IL2CPP-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = 'ce75914e3ea44baf449ca076d41714a1e9964c30619752d7f8582b3b589fe4b1'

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
