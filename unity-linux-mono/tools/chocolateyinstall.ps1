$ErrorActionPreference = 'Stop';

$packageName    = $env:ChocolateyPackageName
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-Linux-Mono-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = '5f9281848bbe73769e42ec0a8819bf67d59871830a659b2234fc9371328e2eaf'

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
