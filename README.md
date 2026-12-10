# Socialbox Cap'n Proto Schemas

The schemas of the Socialbox protocol, every session message after the handshake, every RPC call
and result, and every object a client or server sends is one of the structs defined here, encoded with
[Cap'n Proto](https://capnproto.org) in its packed encoding.

## Contents

| File | What it holds |
| ------------------------- | ---------------------------------------------------------------------------------------------------- |
| `core.capnp` | Shared types (UUIDs, plain values, errors) and the contents of an RPC envelope |
| `enums.capnp` | The protocol's general enums |
| `enums/*.capnp` | The enums of each area: accounts, boards, bots, chats, contacts, files, inbox, shareables and spaces |
| `objects.capnp` | The protocol's general objects |
| `objects/*.capnp` | The objects of each area, from account logs to update streams |
| `objects/methods.capnp` | The types method parameters share, such as `PageQuery` |
| `objects/methods/*.capnp` | The parameters and results of every method, one file per function set |
| `interfaces.capnp` | The RPC interfaces, `Session` (the bootstrap capability), one per function set, and `UpdateListener` |

The schemas import `/capnp/rpc.capnp` and `/capnp/stream.capnp` from the Cap'n Proto installation. Those files belong
to the Cap'n Proto project and are never copied here, so a build needs Cap'n Proto's standard schemas installed (on
Debian and Ubuntu they come with `libcapnp-dev`).

## Building

The build needs `make`, GNU `tar`, `sha256sum` and Cap'n Proto 1.0 or later with its standard schemas (on Debian
and Ubuntu, `apt install capnproto libcapnp-dev`).

| Target | What it does |
| --- | --- |
| `make check` | Compiles every schema and fails on any error, such as bad syntax, a duplicate id or a missing import |
| `make build` | Writes `build/socialbox-schemas.bin` |
| `make dist` | Writes `build/socialbox-capnp-<version>.tar.gz` and `build/SHA256SUMS` |
| `make clean` | Removes `build/` |

`CAPNP` selects another compiler and `VERSION` names the package, which by default is the output of
`git describe --tags`. The schemas are compiled in a fixed order, and the package is written with fixed owners and
times, so the same commit builds the same files everywhere.


## License

Copyright (C) 2022-2026 Nosial. The schemas are free software under the GNU General Public License version 3 or
later. See [LICENSE](LICENSE).
