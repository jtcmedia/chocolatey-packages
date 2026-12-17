$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/d6f3d73be958/TargetSupportInstaller/UnitySetup-WebGL-Support-for-Editor-6000.7.1f1.exe'
$checksum64     = '7b9ebb6da5278091cabcd8c84ef16bf15e558e3ae6c17d01a6670f9ff2a3e149'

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
