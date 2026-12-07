#!/bin/bash
# After a Ubuntu release upgrade: re-enable the third-party apt repos the upgrader disabled
# (Caddy, Tailscale, NodeSource). Run with sudo.
set -euo pipefail
cd /etc/apt/sources.list.d
suite=$(. /etc/os-release && echo "$VERSION_CODENAME")

cat > tailscale.sources <<EOF
Types: deb
URIs: https://pkgs.tailscale.com/stable/ubuntu
Suites: $suite
Components: main
Signed-By: /usr/share/keyrings/tailscale-archive-keyring.gpg
EOF

cat > caddy-stable.sources <<'EOF'
Types: deb
URIs: https://dl.cloudsmith.io/public/caddy/stable/deb/debian
Suites: any-version
Components: main
Signed-By: /usr/share/keyrings/caddy-stable-archive-keyring.gpg
EOF

[ -f nodesource.sources ] && sed -i '/^Enabled: no$/d' nodesource.sources
rm -f tailscale.list tailscale.list.disabled caddy-stable.list.disabled

apt-get update
apt list --upgradable
