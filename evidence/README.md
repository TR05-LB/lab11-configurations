# Build and installation verification

[Verification video](verification.mp4) records the Windows Command Prompt window while the MSI and DEB are rebuilt. It shows the submitted packages being reinstalled, checked, and run on Windows and Ubuntu 24.04 via WSL. The transcripts below document the original builds and installations.

| Evidence | Captured output |
| --- | --- |
| [Windows build](windows-build.txt) | C++ compilation and WiX MSI build |
| [Windows installation](windows-install.txt) | Windows Installer success, Installed Apps registration, installed files, and greeting |
| [Windows package metadata](windows-metadata.txt) | WiX inspection of the compiled MSI |
| [Debian build](debian-build.txt) | GCC compilation, dpkg-deb build, package metadata, and file listing |
| [Debian installation](debian-install.txt) | dpkg installation, installed package and file listings, and greeting |
