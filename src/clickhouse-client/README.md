# clickhouse-client

Install `clickhouse-client`, the command-line client for [ClickHouse](https://clickhouse.com), from ClickHouse's signed `stable` apt repository.

## Usage

```json
"features": {
  "ghcr.io/CargoSense/devcontainer-features/clickhouse-client:1": {}
}
```

## Options

| Option ID | Description                               | Type   | Default Value |
|:----------|:------------------------------------------|:-------|:--------------|
| `version` | The clickhouse-client version to install. | string | `latest`      |

A pinned version is a full package version such as `26.8.51.4`; `apt-cache madison clickhouse-client` lists them once the repository is added.

## Image size

The client ships inside `clickhouse-common-static`, the single ClickHouse binary, so the Feature adds about 600 MB to the image. ClickHouse publishes no smaller client-only package.

## OS Support

This Feature should work on recent versions of Debian/Ubuntu and Linux distributions using the [apt](https://wiki.debian.org/AptCLI) management tool.
