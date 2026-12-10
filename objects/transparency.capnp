@0x964943682b2a91cd;

using Cryptography = import "/objects/cryptography.capnp";

# The signed head of a domain's transparency log.
struct TransparencyHead {
  domain @0 :Text;
  size @1 :Int64;
  historyRoot @2 :Data;
  mapRoot @3 :Data;
  time @4 :Int64;
  hostKey @5 :Cryptography.TypedKey;
  signature @6 :Data;
}

# Where an account stands in a transparency log, with its proofs.
struct TransparencyProof {
  head @0 :TransparencyHead;
  seq @1 :Int64;
  hash @2 :Data;
  map @3 :List(Data);
  history @4 :List(Data);
  consistency @5 :List(Data);
}