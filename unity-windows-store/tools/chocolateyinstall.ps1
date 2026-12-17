$ErrorActionPreference = 'Stop';

$url64          = 'https://download.unity3d.com/download_unity/d6f3d73be958/TargetSupportInstaller/UnitySetup-Universal-Windows-Platform-Support-for-Editor-6000.7.1f1.exe'
$checksum64     = '02786e7e05a50f2a561b3d8fb6b6de218d602564c933a77d742d20b2d62d158f'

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
