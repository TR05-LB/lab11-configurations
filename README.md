# Lab 11 Configuration and Deployment Tools

Hello World prints `Hello, World from Taha_Ramadan!` and exits successfully. This repository contains the C++ and C implementations, the Windows x64 MSI and Debian amd64 DEB, and the packaging sources.

## Windows MSI

From the repository root in PowerShell, use an x64 MinGW-w64 `g++` on PATH and WiX 4.0.6. WiX can be installed with the .NET SDK using `dotnet tool install --global wix --version 4.0.6`. See the [WiX CLI documentation](https://docs.firegiant.com/wix/tools/wixexe/).

```powershell
.\packaging\windows\build.ps1
msiexec.exe /i ".\dist\helloworld_Taha_Ramadan.msi" /qb
& "$env:LOCALAPPDATA\Programs\Hello World - Taha Ramadan\helloworld.exe"
```

The MSI installs for the current user. Its main feature groups the executable, README, and user guide. Each file belongs to a component that Windows Installer tracks for installation and removal. The directory table places the executable below the current user's local Programs folder and both documents in its `docs` subfolder. The MSI Property table contains the display name, version, manufacturer, product code, and upgrade code.

## Debian DEB

On Debian 12 or Ubuntu 24.04 amd64, use GCC, the standard C headers, and `dpkg-deb`. From the repository root:

```bash
bash packaging/debian/build.sh
dpkg-deb --info dist/helloworld_Taha_Ramadan.deb
dpkg-deb --contents dist/helloworld_Taha_Ramadan.deb
sudo apt install ./dist/helloworld_Taha_Ramadan.deb
dpkg -l helloworld
helloworld
```

The DEB control archive contains the [control file](packaging/debian/control), which sets the package name, version, section, priority, architecture, maintainer, dependency, and description. The data archive installs the executable in `/usr/local/bin` and the documents in `/usr/share/doc/helloworld`. The executable path follows the layout specified in the lab handout.

The source archive is `dist/source.zip`.
