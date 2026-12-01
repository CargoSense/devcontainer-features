#!/usr/bin/env bash

set -e

# Optional: Import test library bundled with the devcontainer CLI
# shellcheck source=/dev/null
source dev-container-features-test-lib

# Feature-specific tests
check "version" clickhouse-client --version
check "which clickhouse-client" bash -c "which clickhouse-client | grep /usr/bin/clickhouse-client"

# Report result
reportResults
