@0xc930beeb57f7427a;

using Core = import "/core.capnp";
using Enums = import "/enums.capnp";
using Cryptography = import "/objects/cryptography.capnp";
using Files = import "/objects/files.capnp";

# A retiring host key's signature over its successor.
struct HostKeyEndorsement {
  domain @0 :Text;
  key @1 :Cryptography.TypedKey;
  issued @2 :Int64;
  endorser @3 :Cryptography.TypedKey;
  signature @4 :Data;
}

# A document of the server, such as its terms of service.
struct ServerDocument {
  type @0 :Enums.DocumentType;
  hasType @1 :Bool;
  title @2 :Text;
  contentType @3 :Text;
  content @4 :Text;
  updated @5 :Int64;
}

# The server's signed description of itself.
struct ServerInfo {
  domain @0 :Text;
  protocol @1 :Text;
  crypto @2 :Cryptography.CryptographyParameters;
  keys @3 :List(Text);
  transports @4 :List(Enums.TransportType);
  capabilities @5 :List(Text);
  properties @6 :Core.Value;
  picture @7 :Files.FileReference;
  issued @8 :Int64;
  hostKey @9 :Cryptography.TypedKey;
  signature @10 :Data;
  endorsements @11 :List(HostKeyEndorsement);
}