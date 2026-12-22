@0x9ef1bd26f7a97305;

using Cryptography = import "/objects/cryptography.capnp";

# A root secret sealed to one session, with the chain to the newest generation.
struct KeyBox {
  recipient @0 :Cryptography.TypedKey;
  generation @1 :Int64;
  box @2 :Cryptography.SealedKey;
  chain @3 :List(RootLink);
}

# One generation's root secret, sealed under the one before.
struct RootLink {
  generation @0 :Int64;
  sealed @1 :Data;
  heads @2 :Data;
}

# A sync record that changed, and its positions.
struct SyncChange {
  recordId @0 :Data;
  revision @1 :Int64;
  modseq @2 :Int64;
}

# A sealed sync record.
struct SyncRecord {
  recordId @0 :Data;
  revision @1 :Int64;
  generation @2 :Int64;
  value @3 :Data;
  modseq @4 :Int64;
}

# A write of a sealed sync record, applied if the record is at the expected revision.
struct SyncWrite {
  recordId @0 :Data;
  expectedRevision @1 :Int64;
  generation @2 :Int64;
  value @3 :Data;
}