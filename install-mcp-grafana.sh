#!/usr/bin/env bash
set -euo pipefail

case "$(uname -m)" in
aarch64) arch=arm64 ;;
x86_64) arch=x86_64 ;;
*)
    echo "unsupported architecture: $(uname -m)" >&2
    exit 1
    ;;
esac
asset="mcp-grafana_Linux_${arch}.tar.gz"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

gh release download -R grafana/mcp-grafana -D "$tmp" -p "$asset" -p '*_checksums.txt'
(cd "$tmp" && sha256sum --check --ignore-missing ./*_checksums.txt)
tar -xzf "$tmp/$asset" -C "$tmp" mcp-grafana
install -D -m 755 "$tmp/mcp-grafana" ~/.local/bin/mcp-grafana
