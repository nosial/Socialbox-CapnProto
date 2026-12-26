@0xf7ea61cc2650ef87;

using Core = import "/core.capnp";
using Enums = import "/enums.capnp";
using Boards = import "/objects/boards.capnp";
using Bots = import "/objects/bots.capnp";
using Chats = import "/objects/chats.capnp";
using Accounts = import "/objects/accounts.capnp";
using Files = import "/objects/files.capnp";
using Inbox = import "/objects/inbox.capnp";
using Management = import "/objects/management.capnp";
using Spaces = import "/objects/spaces.capnp";
using Sync = import "/objects/sync.capnp";
using Cryptography = import "/objects/cryptography.capnp";

# An identity of another network a message speaks for. Its address is that network's own name for it, never a Socialbox address.
struct Alias {
  address @0 :Text;
  name @1 :Text;
  network @2 :Text;
  picture @3 :Picture;
}

# What a challenge asks the user to enter.
struct ChallengeInput {
  type @0 :Enums.InputType;
  hasType @1 :Bool;
  parameter @2 :Text;
  length @3 :Int32;
  hasLength @4 :Bool;
  contentType @5 :Text;
  url @6 :Text;
}

# A step a session has to take, and the method that answers it.
struct Challenge {
  flag @0 :Enums.SessionFlag;
  hasFlag @1 :Bool;
  method @2 :Text;
  parameters @3 :Core.Value;
  optional @4 :Bool;
  input @5 :ChallengeInput;
}

# What a cleanup freed, and the usage afterwards.
struct CleanupResult {
  freed @0 :List(Freed);
  usage @1 :List(UsageEntry);

  # What one scope freed.
  struct Freed {
    scope @0 :Text;
    bytes @1 :Int64;
    items @2 :Int64;
  }
}

# A page of inbox items after a cursor.
struct CursorPageOfInboxItem {
  items @0 :List(Inbox.InboxItem);
  cursor @1 :Int64;
  more @2 :Bool;
  reset @3 :Bool;
}

# A page of a private space's sealed records after a cursor.
struct CursorPageOfSealedRecord {
  items @0 :List(Spaces.SealedRecord);
  cursor @1 :Int64;
  more @2 :Bool;
  reset @3 :Bool;
}

# A page of sync records after a cursor.
struct CursorPageOfSyncRecord {
  items @0 :List(Sync.SyncRecord);
  cursor @1 :Int64;
  more @2 :Bool;
  reset @3 :Bool;
}

# An event of the events stream.
struct Event {
  id @0 :Int64;
  type @1 :Enums.EventType;
  hasType @2 :Bool;
  data @3 :Core.Value;
  created @4 :Int64;
}

# A profile information field.
struct InformationField {
  name @0 :Enums.InformationFieldName;
  hasName @1 :Bool;
  value @2 :Text;
  privacy @3 :Enums.PrivacyState;
  hasPrivacy @4 :Bool;
}

# A numbered page of boards.
struct PageOfBoardInfo {
  items @0 :List(Boards.BoardInfo);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of board items.
struct PageOfBoardItemView {
  items @0 :List(Boards.BoardItemView);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of chats.
struct PageOfChatInfo {
  items @0 :List(Chats.ChatInfo);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of files.
struct PageOfFileInfo {
  items @0 :List(Files.FileInfo);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of join requests.
struct PageOfJoinRequest {
  items @0 :List(Spaces.JoinRequest);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of peer addresses.
struct PageOfPeerAddress {
  items @0 :List(Text);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of accounts, as administrators see them.
struct PageOfManagementAccountInfo {
  items @0 :List(Management.ManagementAccountInfo);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of hosted spaces, as administrators see them.
struct PageOfManagementSpaceInfo {
  items @0 :List(Management.ManagementSpaceInfo);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of reported subjects.
struct PageOfManagementReportInfo {
  items @0 :List(Management.ManagementReportInfo);
  page @1 :Int32;
  more @2 :Bool;
}

# A numbered page of administrator actions.
struct PageOfManagementLogEntry {
  items @0 :List(Management.ManagementLogEntry);
  page @1 :Int32;
  more @2 :Bool;
}

# A peer, as the caller may see it.
struct Peer {
  address @0 :Text;
  accountKey @1 :Cryptography.TypedKey;
  information @2 :List(InformationField);
  flags @3 :List(Enums.PeerFlag);
  registered @4 :Int64;
  bot @5 :Bots.BotProfile;
  picture @6 :Picture;
  movedTo @7 :Text;
}

# A display picture, fetched from the domain of whoever shows it. Only a private space's picture has a key.
struct Picture {
  pictureUuid @0 :Core.Uuid;
  hash @1 :Data;
  size @2 :Int64;
  key @3 :Data;
}

# The state of a session.
struct SessionInfo {
  sessionUuid @0 :Core.Uuid;
  address @1 :Text;
  authenticated @2 :Bool;
  flags @3 :List(Enums.SessionFlag);
  challenges @4 :List(Challenge);
  created @5 :Int64;
  expires @6 :Int64;
}

# The outcome of verifying a content signature, and the session that made it.
struct SignatureVerification {
  status @0 :Enums.SignatureStatus;
  hasStatus @1 :Bool;
  session @2 :Accounts.AccountSession;
}

# A host-signed statement of where an account stands.
struct Standing {
  address @0 :Text;
  sessionKey @1 :Cryptography.TypedKey;
  status @2 :Enums.StandingStatus;
  hasStatus @3 :Bool;
  logSeq @4 :Int64;
  logHash @5 :Data;
  issued @6 :Int64;
  expires @7 :Int64;
  hostKey @8 :Cryptography.TypedKey;
  signature @9 :Data;
}

# The usage of one scope against its limits.
struct UsageEntry {
  scope @0 :Text;
  bytes @1 :Int64;
  bytesLimit @2 :Int64;
  items @3 :Int64;
  itemsLimit @4 :Int64;
}

# A numbered page of server blocks.
struct PageOfManagementBlockEntry {
  items @0 :List(Management.ManagementBlockEntry);
  page @1 :Int32;
  more @2 :Bool;
}

# A page of open invitations.
struct PageOfManagementInvitationEntry {
  items @0 :List(Management.ManagementInvitationEntry);
  page @1 :Int32;
  more @2 :Bool;
}
