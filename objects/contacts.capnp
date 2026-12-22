@0x8c84138ebca685e3;

using Core = import "/core.capnp";
using Enums = import "/enums/contacts.capnp";
using Cryptography = import "/objects/cryptography.capnp";

# Whether a trust grant holds, and the revocation that ended it.
struct GrantCheck {
  status @0 :Enums.GrantStatus;
  hasStatus @1 :Bool;
  revocation @2 :RelationshipEntry;
}

# A signed entry of a block list or a grant revocation list.
struct RelationshipEntry {
  address @0 :Text;
  seq @1 :Int64;
  prev @2 :Data;
  type @3 :Enums.RelationshipEntryType;
  hasType @4 :Bool;
  tag @5 :Data;
  grantUuid @6 :Core.Uuid;
  time @7 :Int64;
  signer @8 :Cryptography.TypedKey;
  signature @9 :Data;
}

# The position and hash of the newest entry of a relationship list.
struct RelationshipHead {
  seq @0 :Int64;
  hash @1 :Data;
  time @2 :Int64;
}

# A page of a relationship list, with the salt its tags are made under.
struct RelationshipPage {
  salt @0 :Data;
  entries @1 :List(RelationshipEntry);
  more @2 :Bool;
}

# A signed grant of trust from one account to another.
struct TrustGrant {
  grantUuid @0 :Core.Uuid;
  grantor @1 :Text;
  grantee @2 :Text;
  scopes @3 :List(Text);
  issued @4 :Int64;
  expires @5 :Int64;
  signer @6 :Cryptography.TypedKey;
  signature @7 :Data;
}
# A pass to find and write to an account that is not discoverable. A contact pass carries the trust grant it belongs
# to when it is shown to resolve. A pass with a scope only opens the mailbox, and only for one thread.
struct ReachPass {
  passUuid @0 :Core.Uuid;
  type @1 :Enums.ReachPassType;
  hasType @2 :Bool;
  token @3 :Data;
  grant @4 :TrustGrant;
  scope @5 :Core.Uuid;
}

# A scoped pass of one account, as a message or a private space hands it to the others there.
struct SharedPass {
  account @0 :Text;
  pass @1 :ReachPass;
}

# Whether an account can be found by anyone, and the key its home server checks its reach passes with.
struct ReachSettings {
  key @0 :Data;
  discoverable @1 :Bool;
}
