param([string]$WixBin)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$exe = "$env:LOCALAPPDATA\Programs\HelloWorld_Mohammad_Kourani\helloworld.exe"
Write-Output 'Windows installed application verification'
$out = & $exe
Write-Output $out
if ($out -ne 'Hello, World from Mohammad_Kourani!') { throw 'Greeting mismatch' }
& $exe --help
& $exe --version
$ErrorActionPreference = 'Continue'
& $exe --invalid 2>&1 | ForEach-Object { Write-Output $_.ToString() }
$ErrorActionPreference = 'Stop'
if ($LASTEXITCODE -ne 1) { throw 'Error exit status mismatch' }
foreach ($f in @('README.md','user_guide.txt')) {
 if (!(Test-Path "$env:LOCALAPPDATA\Programs\HelloWorld_Mohammad_Kourani\docs\$f")) { throw "Missing $f" }
}
Get-ItemProperty @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*') -ErrorAction SilentlyContinue | Where-Object DisplayName -eq 'Hello World - Mohammad Kourani' | Format-List DisplayName,DisplayVersion,Publisher,PSChildName
Write-Output 'Windows greeting, options, error exit status and documentation: PASS'
