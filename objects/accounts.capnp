@0x95bfc3780ba169ad;

using Core = import "/core.capnp";
using Enums = import "/enums/accounts.capnp";
using Contacts = import "/objects/contacts.capnp";
using Cryptography = import "/objects/cryptography.capnp";
using Transparency = import "/objects/transparency.capnp";

# The account key's approval of one change to a second factor, by one session.
struct FactorAuthorization {
  address @0 :Text;
  method @1 :Text;
  session @2 :Core.Uuid;
  time @3 :Int64;
  signer @4 :Cryptography.TypedKey;
  signature @5 :Data;
}

# A signed entry of an account log.
struct AccountLogEntry {
  address @0 :Text;
  seq @1 :Int64;
  prev @2 :Data;
  type @3 :Enums.AccountLogEntryType;
  hasType @4 :Bool;
  key @5 :Cryptography.TypedKey;
  kexKey @6 :Cryptography.TypedKey;
  members @7 :List(Cryptography.TypedKey);
  blocksHead @8 :Contacts.RelationshipHead;
  revocationsHead @9 :Contacts.RelationshipHead;
  time @10 :Int64;
  signer @11 :Cryptography.TypedKey;
  signature @12 :Data;
  chainFrom @13 :Int64;
  compromised @14 :Bool;
  rootCheck @15 :Data;
  spaceHeads @16 :List(Data);
}

# A page of an account log. The receipts are the proofs the home server made of the new head when the recovery key replaced entries.
struct AccountLogPage {
  entries @0 :List(AccountLogEntry);
  receipts @1 :List(Transparency.TransparencyProof);
}

# The position and hash of the newest entry of a log.
struct AccountLogHead {
  seq @0 :Int64;
  hash @1 :Data;
}

# A session of an account, as its account log describes it.
struct AccountSession {
  signingKey @0 :Cryptography.TypedKey;
  kexKey @1 :Cryptography.TypedKey;
  added @2 :Int64;
  revoked @3 :Int64;
  status @4 :Enums.SessionStatus;
  hasStatus @5 :Bool;
  blocksHead @6 :Contacts.RelationshipHead;
  revocationsHead @7 :Contacts.RelationshipHead;
  compromised @8 :Bool;
  spaceHeads @9 :List(Data);
}

# The log heads a sender's server saw when it stamped a delivery, with the transparency roots that hold them.
struct Witness {
  author @0 :AccountLogHead;
  peer @1 :AccountLogHead;
  authorSize @2 :Int64;
  authorRoot @3 :Data;
  peerSize @4 :Int64;
  peerRoot @5 :Data;
}

# An invitation to register on a server, as its creator sees it. The code is shown only once, when it is created.
struct Invitation {
  invitationUuid @0 :Core.Uuid;
  maxUses @1 :Int64;
  uses @2 :Int64;
  expires @3 :Int64;
  created @4 :Int64;
}

# A new invitation with its code, which the server does not keep.
struct InvitationCreated {
  invitation @0 :Invitation;
  code @1 :Text;
}

# What the calling account may still invite.
struct InvitationAllowance {
  allowed @0 :Bool;
  available @1 :Int64;
  open @2 :Int64;
  maxOpen @3 :Int64;
  maxUses @4 :Int64;
  remaining @5 :Int64;
  hasRemaining @6 :Bool;
  resets @7 :Int64;
}
