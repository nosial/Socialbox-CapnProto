@0xe24d9c3c4981fbff;

using Core = import "/core.capnp";
using Enums = import "/enums/spaces.capnp";

# A request to join a space.
struct JoinRequest {
  address @0 :Text;
  note @1 :Text;
  created @2 :Int64;
}

# A sealed record of a private space.
struct SealedRecord {
  recordUuid @0 :Core.Uuid;
  epoch @1 :Int64;
  recordClass @2 :Enums.RecordClass;
  hasRecordClass @3 :Bool;
  sealed @4 :Data;
  modseq @5 :Int64;
  stored @6 :Int64;
  files @7 :List(Core.Uuid);
}

# A property of a space, set with its settings.
struct SpaceProperty {
  name @0 :Enums.SpacePropertyName;
  hasName @1 :Bool;
  value @2 :Text;
}

# A proof of membership, administration or ownership of a private space.
struct SpaceProof {
  epoch @0 :Int64;
  admin @1 :Bool;
  time @2 :Int64;
  signature @3 :Data;
  owner @4 :Bool;
}