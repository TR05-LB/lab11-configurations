# Build and installation verification

The screenshots show the actual Windows Command Prompt window. The Debian commands ran in Ubuntu 24.04 through WSL.

| Screenshot | Shows |
| --- | --- |
| [Windows MSI build](windows-msi-build.png) | C++ compilation, WiX package creation, and MSI properties |
| [Windows MSI installation](windows-msi-install.png) | Successful reinstall of the submitted MSI, Installed Apps registration, and the greeting |
| [Ubuntu DEB build](ubuntu-deb-build.png) | `dpkg -b` package creation and control metadata |
| [Ubuntu DEB installation](ubuntu-deb-install.png) | Successful reinstall of the submitted DEB, dpkg package listing, and the greeting |

The original [Windows build](windows-build.txt), [Windows installation](windows-install.txt), [MSI metadata](windows-metadata.txt), [Debian build](debian-build.txt), and [Debian installation](debian-install.txt) transcripts are available as text.
