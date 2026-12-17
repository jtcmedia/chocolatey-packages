$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/d6f3d73be958/TargetSupportInstaller/UnitySetup-Windows-IL2CPP-Support-for-Editor-6000.7.1f1.exe'
$checksum64     = '85fe439ec0e7421efefc1b7502f937707143873ca8fea66265065ae1a92599a8'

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
