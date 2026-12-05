$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-Mac-Mono-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = '85ecdcf0daecba28e9c816f2f376b110744a4eed11aaa8afaf99b37cb0dcf546'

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
