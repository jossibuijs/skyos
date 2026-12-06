# SkyOS architecture

SkyOS is a distribution, not an emulator. A user installs it to a computer and boots it directly through UEFI. The Linux kernel handles hardware; the SkyOS layer supplies the system experience and compatibility services.

```text
PC hardware / UEFI
        |
SkyOS bootloader + Linux kernel
        |
SkyOS desktop, installer, updates, settings
   |             |                  |
Linux apps   Android container   Windows compatibility / VM
            (Waydroid)          (Wine, Proton, optional Windows VM)
```

## Hardware target

The first release targets 64-bit Intel and AMD PCs that boot using UEFI. ARM hardware can be a later port because Android support and Windows compatibility have different constraints there.

## Non-goals for version 0.1

- Claiming every Windows program will work.
- Bundling Windows itself or a Windows licence.
- Supporting all Android devices; SkyOS initially targets PC hardware.
