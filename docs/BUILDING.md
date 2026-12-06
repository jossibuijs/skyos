# Build SkyOS Horizon

SkyOS uses Debian `live-build` to create a UEFI x86-64 ISO. It must run in a Linux environment.

After installing Debian through WSL, run:

```bash
sudo apt update && sudo apt install -y live-build debootstrap xorriso
```

Then run this from the SkyOS project folder:

```powershell
.\scripts\build-image.ps1
```

The ISO and SHA-256 checksum will be placed in `outputs/`. Test it in a virtual machine before writing a USB installer.
