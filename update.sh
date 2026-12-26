#!/usr/bin/env bash
# Point the formula at the latest release on PyPI. Changes nothing if it is current.
set -euo pipefail

formula="$(dirname "$0")/Formula/syslog2cef.rb"
read -r version url sha256 < <(curl -fsS https://pypi.org/pypi/syslog2cef/json |
    jq -r '.info.version as $v | .urls[] | select(.packagetype == "sdist") | "\($v) \(.url) \(.digests.sha256)"')
[[ $version =~ ^[0-9]+(\.[0-9]+)+$ && $sha256 =~ ^[0-9a-f]{64}$ &&
    $url == "https://files.pythonhosted.org/packages/"*"/syslog2cef-$version.tar.gz" ]] ||
    { echo "unexpected answer from PyPI: $version $url $sha256" >&2; exit 1; }
sed -E -e "s|^  url \".*\"|  url \"$url\"|" -e "s|^  sha256 \".*\"|  sha256 \"$sha256\"|" "$formula" >"$formula.new"
mv "$formula.new" "$formula"
echo "$version"
