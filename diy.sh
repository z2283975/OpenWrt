#!/bin/bash
set -eu

# Set the default LAN address in the source's default config generator.
CONFIG_GENERATE="package/base-files/files/bin/config_generate"

if [ -f "$CONFIG_GENERATE" ]; then
    sed -i 's/192\.168\.1\.1/192.168.10.1/g' "$CONFIG_GENERATE"
fi

# Set Argon as the default LuCI theme on first boot.
mkdir -p package/base-files/files/etc/uci-defaults

cat > package/base-files/files/etc/uci-defaults/99-default-theme <<'EOF'
#!/bin/sh
uci set luci.main.mediaurlbase='/luci-static/argon'
uci commit luci
exit 0
EOF

chmod +x package/base-files/files/etc/uci-defaults/99-default-theme

















