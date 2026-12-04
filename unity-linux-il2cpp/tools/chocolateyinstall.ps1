$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/ab2f669eaf9f/TargetSupportInstaller/UnitySetup-Linux-IL2CPP-Support-for-Editor-6000.6.12f1.exe'
$checksum64     = 'cdb5531ba8fd1a1b5ef2c186b2675687f1ec311d7b13c599e3f555d299b28038'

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
