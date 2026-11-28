param([Parameter(Mandatory=$true)][string]$WixBin)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
Set-Location $root
New-Item -ItemType Directory -Force build/windows,dist | Out-Null
$csc = "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
& $csc /nologo /optimize+ /target:exe "/out:$root\build\windows\helloworld.exe" "$root\src\windows\HelloWorld.cs"
if ($LASTEXITCODE -ne 0) { throw 'C# compilation failed' }
Write-Output "WiX candle.exe: compiling packaging\windows\Product.wxs"
& "$WixBin\candle.exe" -nologo "-dBuildDir=$root\build\windows" "-dProjectDir=$root" -out build/windows/Product.wixobj packaging/windows/Product.wxs
if ($LASTEXITCODE -ne 0) { throw 'WiX compilation failed' }
Write-Output "WiX light.exe: linking dist\helloworld_Mohammad_Kourani.msi"
& "$WixBin\light.exe" -nologo -sw1076 -ext WixUIExtension -out dist/helloworld_Mohammad_Kourani.msi build/windows/Product.wixobj
if ($LASTEXITCODE -ne 0) { throw 'MSI linking failed' }
Write-Output 'MSI build completed successfully.'
