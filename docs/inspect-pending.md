# Deployment inspection (#350)

`scripts/inspect.sh` provides a read-only view of deployment state.

- `bash scripts/inspect.sh --summary` (default) shows the network and the
  number of deployment records.
- `bash scripts/inspect.sh --pending` lists disputed bounties, pending upgrade
  information and relayer quota usage in a single command.

Set `NETWORK=testnet` (default) or `NETWORK=mainnet`. No write operations are
performed; the script only reads files under `deployments/<network>/`. Missing
sections are reported explicitly rather than silently omitted.
