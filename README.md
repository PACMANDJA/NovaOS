# NovaOS

NovaOS is a cyberpunk-themed, Linux-based live ISO project featuring:
- GRUB boot menu + custom splash
- Electron desktop shell (custom DE-like UI)
- Integrated NovaBrowse browser
- Installer wizard UI, settings, package UI, terminal emulator, widgets
- ISO build pipeline for Ubuntu hosts
- Windows `setup.exe` launcher bootstrap (NSIS)

## Project Layout

Binary image assets are generated at build time by `scripts/generate_assets.py` to keep the repository text-only for GitHub transport compatibility.


- `config/` live-build config and chroot includes
- `desktop-shell/` NovaOS desktop environment shell (Electron)
- `novabrowse/` Electron browser
- `apps/` built-in NovaOS apps
- `scripts/` build/install helper scripts
- `iso/boot/grub/` GRUB config + splash
- `nsis/` Windows launcher installer config

## Ubuntu build prerequisites

```bash
sudo apt update
sudo apt install -y live-build xorriso squashfs-tools grub-pc-bin grub-efi-amd64-bin mtools \
  nodejs npm rsync
```

## Build NovaBrowse and Desktop Shell

```bash
cd novabrowse && npm install && npm run build && cd ..
cd desktop-shell && npm install && npm run build && cd ..
```

## Build the ISO (Ubuntu)

```bash
chmod +x scripts/build_iso.sh
./scripts/build_iso.sh
```

Output ISO: `out/NovaOS-Installer-ISO.iso`

## Installation requirements by target

### Real hardware (recommended minimum)
- **CPU:** 64-bit dual-core (x86_64)
- **RAM:** 4 GB minimum (2 GB may boot but is not recommended)
- **Storage:** 20 GB free disk space
- **Boot support:** BIOS or UEFI with USB/DVD boot enabled
- **Install media:** USB drive (8 GB+) prepared with Ventoy or equivalent ISO writer
- **Graphics:** Standard framebuffer-compatible GPU (safe graphics boot entry available)

### UTM SE on iOS (resource-constrained profile)
- **VM architecture:** x86_64
- **vCPU:** 2 cores
- **RAM:** 2 GB minimum, 4 GB recommended for smoother Electron apps
- **Virtual disk:** 12 GB minimum, 20 GB recommended
- **Boot media:** `out/NovaOS-Installer-ISO.iso`
- **Tip:** Start with safe graphics boot if display issues occur

### VirtualBox (desktop virtualization)
- **Host OS:** Windows, macOS, or Linux with Oracle VirtualBox installed
- **Guest type:** Linux / Ubuntu (64-bit)
- **vCPU:** 2+ cores
- **RAM:** 4 GB recommended
- **Disk:** 20 GB dynamic VDI recommended
- **Boot media:** attach `out/NovaOS-Installer-ISO.iso` to optical drive

### Other hypervisors (VMware, QEMU/KVM, GNOME Boxes, Proxmox)
- **Architecture:** x86_64 VM
- **vCPU:** 2+ cores
- **RAM:** 4 GB target (2 GB minimal)
- **Disk:** 20 GB recommended
- **Boot mode:** BIOS or UEFI supported
- **ISO:** use `out/NovaOS-Installer-ISO.iso`

## Test in VirtualBox

1. Open VirtualBox -> **New**
2. Name: `NovaOS`, Type: Linux, Version: Ubuntu (64-bit)
3. RAM: 4096 MB, CPUs: 2+
4. Create VDI: 20 GB dynamic
5. Settings -> Storage -> attach `out/NovaOS-Installer-ISO.iso`
6. Boot VM and select **Boot NovaOS Live** from GRUB.

## Burn to USB with Ventoy

1. Install Ventoy on USB disk from official Ventoy tooling.
2. Copy `out/NovaOS-Installer-ISO.iso` directly onto Ventoy USB partition.
3. Boot target machine from USB and choose NovaOS ISO in Ventoy menu.

## Windows launcher (`setup.exe`)

```bash
# On Windows with NSIS installed:
makensis nsis/NovaOSLauncher.nsi
```

Produces launcher installer that opens NovaOS docs and points users to flashing/testing workflow.

## Notes

- The live system autostarts NovaOS desktop shell.
- Crash handler launches NovaOS crash screen UI.
- Theme files are in `desktop-shell/src/theme.css` and can be customized.

## Advanced Windows/DOS installer flow

NovaOS now includes a dual installer strategy in `windows-installer/`:

1. **DOS-compatible setup.exe path**
   - Source launcher script: `windows-installer/dos/SETUP.EXE.BAT`
   - Convert to `setup.exe` with a DOS-capable BAT-to-EXE packer.
   - Runs in MS-DOS / FreeDOS / DOSBox and stages files under `C:\\NOVAOS`.

2. **Native Windows setup32.exe path (Windows 7/8/8.1/10/11)**
   - Build with NSIS:
     ```bash
     makensis windows-installer/setup32/setup32.nsi
     ```
   - Provides two install options:
     - **Upgrade**: keeps personal files and stages migration intent.
     - **Fresh Install**: stages full wipe intent for NovaOS installer.
   - Adds a boot menu entry `NovaOS Installer`; on reboot users can launch NovaOS setup.

> Important: destructive disk operations are intentionally deferred to the Linux-side NovaOS installer UI for safety.

## Single ISO distribution (bootable + everything included)

`scripts/build_iso.sh` now produces one bootable ISO named **NovaOS Installer ISO** and embeds the full NovaOS project source under `/opt/novos/source` inside the live system, so no Windows EXE is required to obtain files.

```bash
chmod +x scripts/build_project_files_iso.sh
./scripts/build_iso.sh
```

Output:
- `out/NovaOS-Installer-ISO.iso`
