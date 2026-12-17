$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/d6f3d73be958/TargetSupportInstaller/UnitySetup-Linux-Server-Support-for-Editor-6000.7.1f1.exe'
$checksum64     = '9578d045c98f957c7d191b8327d86319c077238e46338f677684984087794558'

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
