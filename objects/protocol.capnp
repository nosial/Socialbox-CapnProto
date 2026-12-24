@0xff15eac5adedfb42;

using Accounts = import "/objects/accounts.capnp";
using Core = import "/core.capnp";
using Cryptography = import "/objects/cryptography.capnp";
using Objects = import "/objects.capnp";

# The body of the client's finish, which says who the session is.
struct ClientFinish {
  identifyAs @0 :Text;
  identityKey @1 :Cryptography.TypedKey;
  genesis @2 :Accounts.AccountLogEntry;
  renews @3 :Core.Uuid;
  visit @8 :Visit;
  clientName @4 :Text;
  clientVersion @5 :Text;
  signature @6 :Data;
  accountProof @7 :Data;
}

# A session's statement that it came to another domain.
struct Visit {
  address @0 :Text;
  domain @1 :Text;
  time @2 :Int64;
  signer @3 :Cryptography.TypedKey;
  signature @4 :Data;
}

# The body of the server's finish, the session or why there is none.
struct FinishResult {
  session @0 :Objects.SessionInfo;
  error @1 :Core.Error;
}
