@0xd2065ee79abf503e;

using Core = import "/core.capnp";
using Enums = import "/enums/chats.capnp";
using SpaceEnums = import "/enums/spaces.capnp";
using Objects = import "/objects.capnp";
using Spaces = import "/objects/spaces.capnp";
using Accounts = import "/objects/accounts.capnp";
using Shareables = import "/objects/shareables.capnp";
using Cryptography = import "/objects/cryptography.capnp";
using P2pEnums = import "/enums/p2p.capnp";

# What changed in a chat after a cursor.
struct ChatChanges {
  chat @0 :Text;
  entries @1 :List(ChatEntry);
  messages @2 :List(ChatMessageView);
  cursor @3 :Int64;
  more @4 :Bool;
}

# The content of a chat message, whose hash the message signs.
struct ChatContent {
  text @0 :Text;
  mentions @1 :List(Text);
  items @2 :List(Shareables.Shareable);
  forward @3 :ChatForward;
  reaction @4 :Text;
  seals @5 :List(ChatRekeySeal);
  epoch @6 :Int64;
  alias @7 :Objects.Alias;
  call @8 :ChatCall;
  logHead @9 :Spaces.SpaceLogHead;
}

# The secret a direct chat's rekey mixes into the next key, sealed to one account's encryption key of a generation.
# check commits to the secret and is the same in both seals, so both accounts derive the same key.
struct ChatRekeySeal {
  generation @0 :Int32;
  seal @1 :Cryptography.SealedKey;
  check @2 :Data;
}

# A direct call, recorded in its chat once it ended.
struct ChatCall {
  callUuid @0 :Core.Uuid;
  media @1 :List(P2pEnums.P2pMediaType);
  outcome @2 :P2pEnums.P2pCallOutcome;
  hasOutcome @3 :Bool;
  duration @4 :Int64;
}

# Where a reader of a chat's changes stands.
struct ChatCursor {
  chat @0 :Text;
  after @1 :Int64;
}

# A signed entry of a chat's log.
struct ChatEntry {
  chat @0 :Text;
  seq @1 :Int64;
  prev @2 :Data;
  type @3 :Enums.ChatEntryType;
  hasType @4 :Bool;
  actor @5 :Text;
  target @6 :Text;
  role @7 :SpaceEnums.SpaceRole;
  hasRole @8 :Bool;
  permissions @9 :List(SpaceEnums.SpacePermission);
  settings @10 :ChatSettings;
  messageUuid @11 :Core.Uuid;
  until @12 :Int64;
  time @13 :Int64;
  signer @14 :Cryptography.TypedKey;
  signature @15 :Data;
  epochKeys @16 :Data;
}

# A sealed event of a direct chat, relayed by the servers.
struct ChatEnvelope {
  chatUuid @0 :Core.Uuid;
  eventUuid @1 :Core.Uuid;
  epoch @2 :Int64;
  sealed @3 :Data;
  seq @4 :Int64;
}

# A message forwarded from another chat, with its signed original.
struct ChatForward {
  chat @0 :Text;
  original @1 :ChatMessage;
  content @2 :Data;
}

# A chat as its server describes it.
struct ChatInfo {
  chat @0 :Text;
  settings @1 :ChatSettings;
  owner @2 :Text;
  admins @3 :Int32;
  members @4 :Int64;
  seq @5 :Int64;
  logHead @6 :Accounts.AccountLogHead;
  created @7 :Int64;
  deleted @8 :Bool;
}

# A signed chat message.
struct ChatMessage {
  chat @0 :Text;
  messageUuid @1 :Core.Uuid;
  author @2 :Text;
  type @3 :Enums.ChatMessageType;
  hasType @4 :Bool;
  targetUuid @5 :Core.Uuid;
  replyToUuid @6 :Core.Uuid;
  contentSha256 @7 :Data;
  time @8 :Int64;
  signer @9 :Cryptography.TypedKey;
  signature @10 :Data;
}

# What a service message of a group chat comes from, which is one of its signed log entries or one signed batch of
# joins and leaves.
struct ChatService {
  entry @0 :ChatEntry;
  roster @1 :ChatRosterBatch;
}

# A message of a chat with its content, its latest edit and its standing, or a service message.
struct ChatMessageView {
  message @0 :ChatMessage;
  content @1 :Data;
  edit @2 :ChatMessage;
  seq @3 :Int64;
  deleted @4 :Bool;
  removed @5 :Bool;
  pinned @6 :Bool;
  reactions @7 :List(ReactionsEntry);
  modseq @8 :Int64;
  withheld @9 :Bool;
  service @10 :ChatService;

  # How many members reacted with one reaction.
  struct ReactionsEntry {
    key @0 :Text;
    value @1 :Int64;
    hasValue @2 :Bool;
  }
}

# Roster changes of a chat its server signed together.
struct ChatRosterBatch {
  chat @0 :Text;
  modseq @1 :Int64;
  time @2 :Int64;
  changes @3 :List(ChatRosterChange);
  signer @4 :Cryptography.TypedKey;
  signature @5 :Data;
}

# A signed join or leave of a chat's roster.
struct ChatRosterChange {
  chat @0 :Text;
  type @1 :Enums.ChatRosterEventType;
  hasType @2 :Bool;
  account @3 :Text;
  time @4 :Int64;
  signer @5 :Cryptography.TypedKey;
  signature @6 :Data;
}

# The settings of a chat.
struct ChatSettings {
  properties @0 :List(Spaces.SpaceProperty);
  posting @1 :SpaceEnums.SpacePosting;
  hasPosting @2 :Bool;
  join @3 :SpaceEnums.SpaceJoin;
  hasJoin @4 :Bool;
  files @5 :Bool;
  reactions @6 :Bool;
  slowMode @7 :Int32;
  history @8 :Bool;
  listed @9 :Bool;
  remote @10 :Bool;
  cleanup @11 :Int64;
  picture @12 :Objects.Picture;
  newcomerWait @13 :Int32;
}

# A sealed signal (such as typing) of a chat, pushed with an update page.
struct ChatSignal {
  chat @0 :Text;
  from @1 :Text;
  type @2 :Text;
  sealed @3 :Data;
}

# The signed content of a typing signal.
struct ChatTyping {
  chat @0 :Text;
  from @1 :Text;
  type @2 :Text;
  time @3 :Int64;
  signer @4 :Cryptography.TypedKey;
  signature @5 :Data;
}

# A direct chat the account has open.
struct DirectChatInfo {
  chatUuid @0 :Core.Uuid;
  peer @1 :Text;
  created @2 :Int64;
}

# The outcome of relaying one direct chat event.
struct DirectChatResult {
  eventUuid @0 :Core.Uuid;
  delivered @1 :Bool;
  error @2 :Int32;
  message @3 :Text;
}

# A direct chat event one server relays to another.
struct DirectDelivery {
  recipient @0 :Text;
  sender @1 :Text;
  envelope @2 :ChatEnvelope;
}

# The sealed content of a direct chat event.
struct DirectEvent {
  message @0 :ChatMessage;
  content @1 :Data;
}

# A sealed signal of a direct chat, relayed by the servers.
struct DirectSignal {
  sender @0 :Text;
  recipient @1 :Text;
  chatUuid @2 :Core.Uuid;
  type @3 :Text;
  sealed @4 :Data;
}