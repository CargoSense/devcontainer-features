#!/usr/bin/env sh

set -e

CLICKHOUSE_CLIENT_VERSION="${VERSION:-"latest"}"

if [ "$(id -u)" -ne 0 ]; then
  printf 'Script must be run as root. Use sudo, su, or add "USER root" to your Dockerfile before running this script.'
  exit 1
fi

curl_installed=""
gpg_installed=""

if ! type curl >/dev/null 2>&1; then
  apt-get update --yes
  apt-get install --no-install-recommends --yes curl ca-certificates

  curl_installed="true"
fi

if ! type gpg >/dev/null 2>&1; then
  apt-get update --yes
  apt-get install --no-install-recommends --yes gpg

  gpg_installed="true"
fi

# ClickHouse signs its deb repository with the key it publishes beside its rpm
# repository; https://clickhouse.com/docs/install/debian_ubuntu uses the same URL.
curl -fsSL https://packages.clickhouse.com/rpm/lts/repodata/repomd.xml.key | gpg --dearmor --yes -o /usr/share/keyrings/clickhouse-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/clickhouse-keyring.gpg arch=$(dpkg --print-architecture)] https://packages.clickhouse.com/deb stable main" > /etc/apt/sources.list.d/clickhouse.list

apt-get update --yes

if [ "${CLICKHOUSE_CLIENT_VERSION}" = "latest" ]; then
  DEBIAN_FRONTEND=noninteractive apt-get install --no-install-recommends --yes clickhouse-client
else
  # clickhouse-client depends on exactly its own version of clickhouse-common-static,
  # so a pinned client needs the matching common package pinned beside it.
  DEBIAN_FRONTEND=noninteractive apt-get install --no-install-recommends --yes \
    clickhouse-client="${CLICKHOUSE_CLIENT_VERSION}" \
    clickhouse-common-static="${CLICKHOUSE_CLIENT_VERSION}"
fi

if [ -n "${curl_installed}" ]; then
  apt purge curl --autoremove --yes
fi

if [ -n "${gpg_installed}" ]; then
  apt purge gpg --autoremove --yes
fi
