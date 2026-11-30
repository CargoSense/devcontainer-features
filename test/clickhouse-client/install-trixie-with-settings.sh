#!/usr/bin/env bash

set -e

# Optional: Import test library bundled with the devcontainer CLI
# shellcheck source=/dev/null
source dev-container-features-test-lib

# Feature-specific tests
check "version" bash -c "clickhouse-client --version | grep 26.8.51.4"
check "which clickhouse-client" bash -c "which clickhouse-client | grep /usr/bin/clickhouse-client"

# Report result
reportResults
