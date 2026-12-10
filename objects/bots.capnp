@0xbf91e83679099d9b;

using Enums = import "/enums/bots.capnp";
using Accounts = import "/objects/accounts.capnp";
using Cryptography = import "/objects/cryptography.capnp";

# A command a bot answers.
struct BotCommand {
  command @0 :Text;
  description @1 :Text;
}

# A new bot and its first key.
struct BotCreated {
  bot @0 :BotInfo;
  key @1 :BotKey;
}

# A bot as its owner sees it.
struct BotInfo {
  address @0 :Text;
  enabled @1 :List(Enums.BotFeature);
  features @2 :List(Enums.BotFeature);
  commands @3 :List(BotCommand);
  keys @4 :List(Cryptography.TypedKey);
  created @5 :Int64;
}

# A key a bot's program signs in with.
struct BotKey {
  address @0 :Text;
  signingKey @1 :Text;
  kexKey @2 :Text;
  hostKeys @3 :List(Text);
  logHead @4 :Accounts.AccountLogHead;
  created @5 :Int64;
}

# What a bot offers, as its peers see it.
struct BotProfile {
  features @0 :List(Enums.BotFeature);
  commands @1 :List(BotCommand);
  custody @2 :Text;
}