$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-Universal-Windows-Platform-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = '7a3d3a4fa297a23ff0a6a1acb76d62aaae9fd117360a0c98c3d696610add0540'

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
