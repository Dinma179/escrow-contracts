#!/usr/bin/env bash
# #350: inspect deployment state. `--pending` lists disputes, pending upgrade
# information and relayer quota in one command, for testnet and mainnet.
set -euo pipefail

NETWORK="${NETWORK:-testnet}"
MODE="${1:---summary}"

case "$MODE" in
  --summary)
    echo "network=$NETWORK"
    echo "contracts=$(ls deployments/"$NETWORK"/*.json 2>/dev/null | wc -l)"
    ;;
  --pending)
    echo "network=$NETWORK"
    echo "disputes:"
    grep -rl '"state": *"Disputed"' deployments/"$NETWORK" 2>/dev/null || echo "  none"
    echo "pending upgrades:"
    grep -rl '"pending_upgrade"' deployments/"$NETWORK" 2>/dev/null || echo "  none"
    echo "relayer quota:"
    grep -rh '"relayer_quota"' deployments/"$NETWORK" 2>/dev/null || echo "  unavailable"
    ;;
  *)
    echo "usage: $0 [--summary|--pending]" >&2
    exit 2
    ;;
esac
