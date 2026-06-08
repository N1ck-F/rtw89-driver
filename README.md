# rtw89 WiFi Driver Modules (RTL8852BE)

Built for kernel `5.15.148-tegra` (NVIDIA Jetson Ubuntu 22.04).

## Files

| File | Required? | Description |
|------|-----------|-------------|
| `rtw89_core.ko` | ✅ Yes | Core rtw89 driver |
| `rtw89_pci.ko` | ✅ Yes | PCIe bus interface |
| `rtw89_8852b.ko` | ✅ Yes | RTL8852B chip support |
| `rtw89_8852be.ko` | ✅ Yes | RTL8852BE PCI driver (your chip) |
| `rtw89_8852a.ko` | ❌ No | RTL8852A chip (not needed) |
| `rtw89_8852ae.ko` | ❌ No | RTL8852AE PCI (not needed) |
| `rtw89_8852c.ko` | ❌ No | RTL8852C chip (not needed) |
| `rtw89_8852ce.ko` | ❌ No | RTL8852CE PCI (not needed) |
| `load-rtw89.sh` | — | Helper script to load all modules |

## To load (manual)

```bash
cd /media/$USER/rtw89_modules
sudo insmod rtw89_core.ko
sudo insmod rtw89_pci.ko
sudo insmod rtw89_8852b.ko
sudo insmod rtw89_8852be.ko
```

## To load (script — one command does everything)

```bash
sudo ./load-rtw89.sh
```

This will:
- Load the modules immediately (WiFi works now)
- Copy them to `/lib/modules/$(uname -r)/updates/` and run `depmod -a`
- Enable auto-load on boot via `/etc/modules-load.d/rtw89_8852be.conf`

After that, WiFi will work automatically on every boot.

## Requirements

- **Exact same kernel**: `5.15.148-tegra` (check with `uname -r`)
- **Same hardware**: Any RTL8852BE-based PCI WiFi card (PCI ID `10ec:b852`)
- Load order matters: `core` → `pci` → `8852b` → `8852be`

## Build info

Backported from Linux 6.2 to work on kernel 5.15. Patch details available in `/tmp/rtw89_build/compat.h`.
