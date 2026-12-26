@0xbfb08dec7dee3cff;

using Core = import "/core.capnp";
using Error = Core.Error;
using BotEnums = import "/enums/bots.capnp";
using Bots = import "/objects/bots.capnp";
using Cryptography = import "/objects/cryptography.capnp";
using Objects = import "/objects.capnp";

struct BotsCreateParameters {
  username @0 :Text;
  displayName @1 :Text;
}

struct BotsCreateResults {
  result @0 :Bots.BotCreated;
  error @1 :Error;
}

struct BotsDeleteParameters {
  bot @0 :Text;
}

struct BotsDeleteResults {
  result @0 :Bool;
  error @1 :Error;
}

struct BotsGetParameters {
  bot @0 :Text;
}

struct BotsGetResults {
  result @0 :Bots.BotInfo;
  error @1 :Error;
}

struct BotsIssueKeyParameters {
  bot @0 :Text;
}

struct BotsIssueKeyResults {
  result @0 :Bots.BotKey;
  error @1 :Error;
}

struct BotsListParameters {
  page @0 :Int32;
  hasPage @1 :Bool;
}

struct BotsListResults {
  result @0 :List(Bots.BotInfo);
  error @1 :Error;
}

struct BotsPressParameters {
  bot @0 :Text;
  action @1 :Text;
  messageUuid @2 :Core.Uuid;
  chatUuid @3 :Core.Uuid;
  space @4 :Text;
  contentSha256 @5 :Data;
}

struct BotsPressResults {
  result @0 :Bool;
  error @1 :Error;
}

struct BotsRevokeKeyParameters {
  bot @0 :Text;
  sessionKey @1 :Cryptography.TypedKey;
}

struct BotsRevokeKeyResults {
  result @0 :Bool;
  error @1 :Error;
}

struct BotsSetCommandsParameters {
  bot @0 :Text;
  commands @1 :List(Bots.BotCommand);
}

struct BotsSetCommandsResults {
  result @0 :Bots.BotProfile;
  error @1 :Error;
}

struct BotsUpdateParameters {
  bot @0 :Text;
  features @1 :List(BotEnums.BotFeature);
}

struct BotsUpdateResults {
  result @0 :Bots.BotInfo;
  error @1 :Error;
}

struct BotsSetRequirementsParameters {
  bot @0 :Text;
  requirements @1 :Bots.BotRequirements;
}

struct BotsSetRequirementsResults {
  result @0 :Bots.BotProfile;
  error @1 :Error;
}

struct BotsPutPictureParameters {
  image @0 :Data;
}

struct BotsPutPictureResults {
  result @0 :Objects.Picture;
  error @1 :Error;
}
