# Build and installation verification

[Verification video](verification.mp4) plays back command output captured during the lab. The transcripts provide the full output for inspection.

| Evidence | Captured output |
| --- | --- |
| [Windows build](windows-build.txt) | C++ compilation and WiX MSI build |
| [Windows installation](windows-install.txt) | Windows Installer success, Installed Apps registration, installed files, and greeting |
| [Windows package metadata](windows-metadata.txt) | WiX inspection of the compiled MSI |
| [Debian build](debian-build.txt) | GCC compilation, dpkg-deb build, package metadata, and file listing |
| [Debian installation](debian-install.txt) | dpkg installation, installed package and file listings, and greeting |
