#!/bin/bash

DIR="$(cd "$(dirname "$0")" && pwd)"
KVER="$(uname -r)"

echo "=== rtw89 RTL8852BE WiFi driver loader ==="
echo "Kernel: $KVER"

# Verify kernel matches
if [ "$KVER" != "5.15.148-tegra" ]; then
    echo "WARNING: built for 5.15.148-tegra, running $KVER"
    echo "Loading anyway — may fail if ABI differs."
fi

# Load for immediate use
echo ""
echo "--- Loading modules for current session ---"
for mod in rtw89_core.ko rtw89_pci.ko rtw89_8852b.ko rtw89_8852be.ko; do
    if [ -f "$DIR/$mod" ]; then
        sudo insmod "$DIR/$mod" 2>/dev/null && echo "  loaded: $mod" || echo "  already loaded: $mod"
    else
        echo "  NOT FOUND: $mod — aborting"
        exit 1
    fi
done

# Install permanently for auto-load on boot
echo ""
echo "--- Installing permanently (auto-load on boot) ---"
DST="/lib/modules/$KVER/updates/drivers/net/wireless/realtek/rtw89"
sudo mkdir -p "$DST"
for mod in rtw89_core.ko rtw89_pci.ko rtw89_8852b.ko rtw89_8852be.ko; do
    sudo cp "$DIR/$mod" "$DST/"
    echo "  installed: $mod"
done
sudo depmod -a
echo "  depmod done"

# Enable auto-load at boot
echo "rtw89_8852be" | sudo tee /etc/modules-load.d/rtw89_8852be.conf > /dev/null
echo "  auto-load enabled (modprobe on boot)"

echo ""
echo "=== Done ==="
echo "WiFi interface should be available now."
echo "On future boots it will load automatically."
