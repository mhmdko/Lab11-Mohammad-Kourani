# Lab 11: Configuration and Deployment Tools

**Mohammad Kourani** | mak156@mail.aub.edu

The Windows C# and Linux C applications print:

```text
Hello, World from Mohammad_Kourani!
```

## Deliverables

- `dist/helloworld_Mohammad_Kourani.msi`: Windows installer.
- `dist/helloworld_Mohammad_Kourani.deb`: Ubuntu/Debian amd64 installer.
- `dist/source.zip`: source, documentation, metadata and build scripts.
- `evidence/`: build/install/verification logs and screenshots.
- `packaging/debian/control`: Debian metadata.
- `packaging/windows/Product.wxs`: MSI directory, component and feature definitions.

## Compile and build on Windows

Requirements: .NET Framework C# compiler and WiX Toolset 3.14.1 build tools.
Download WiX binaries from https://github.com/wixtoolset/wix3/releases/tag/wix3141rtm
and extract them. Run from PowerShell:

```powershell
.\scripts\build-msi.ps1 -WixBin C:\path\to\wix
msiexec /i .\dist\helloworld_Mohammad_Kourani.msi
& "$env:LOCALAPPDATA\Programs\HelloWorld_Mohammad_Kourani\helloworld.exe"
```

The application uses .NET Framework 4, available through .NET Framework 4.x on Windows.
The MSI installs for the current user and requires no system-wide installation directory.

## Compile and build on Debian / Ubuntu

```bash
sudo apt-get update
sudo apt-get install gcc libc6-dev dpkg-dev
bash scripts/build-deb.sh
sudo dpkg -i dist/helloworld_Mohammad_Kourani.deb
helloworld
helloworld --help
helloworld --version
dpkg -l helloworld-mohammad-kourani
```

To compile only: `gcc -std=c11 -Wall -Wextra -Werror -O2 -o helloworld src/linux/helloworld.c`.
The package installs the executable into `/usr/local/bin` as specified in the lab;
normal distribution packages generally use `/usr/bin`. Documentation is in
`/usr/share/doc/helloworld-mohammad-kourani`.

## Package discussion

### MSI

A **directory** defines a destination in the installation tree. This project uses
LocalAppData/Programs/HelloWorld_Mohammad_Kourani and its docs subdirectory.
A **component** is a unit installed, repaired and removed together, identified by
its GUID and key path. Application and Documentation are separate components;
HKCU registry key paths track their per-user installation. A **feature** is a
user-facing group of components; Complete installs both components. WiX candle
compiles the XML into an object, then light links the object and embeds the payload
cabinet into the MSI. Windows Installer records product name, manufacturer,
version and product code and supports repair and removal.

### DEB

A DEB is an ar archive containing debian-binary (format version), control.tar
(metadata), and data.tar (installed files). DEBIAN/control is packaging metadata,
not an installed application file. Package names the installable unit; Version
identifies its release; Section and Priority classify it; Architecture restricts
it to amd64 because it contains a native executable. Maintainer gives the contact,
Depends records the glibc requirement, and Description explains the software.
The package manager uses these fields to track installation and dependencies.
`dpkg-deb --info` inspects metadata; `--contents` lists the payload; `dpkg -i`
installs it and `dpkg -l` verifies registration.

### RPM (optional overview)

An RPM SPEC describes Name, Version, Release, Summary, License and Source metadata.
The %prep, %build and %install sections prepare, compile and stage the files;
%files declares the packaged paths and %changelog records releases. A native C
executable should have a machine architecture, rather than BuildArch: noarch.
The graded MSI and DEB deliverables are provided here.

## Uninstall

Windows: Control Panel > Programs and Features > Hello World - Mohammad Kourani > Uninstall.
Linux: `sudo dpkg -r helloworld-mohammad-kourani`.
See `user_guide.txt` for usage and `evidence/verification.txt` for the recorded checks.
