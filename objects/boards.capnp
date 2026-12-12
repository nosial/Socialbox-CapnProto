@0xa82e1e171600345e;

using Core = import "/core.capnp";
using Enums = import "/enums/boards.capnp";
using SpaceEnums = import "/enums/spaces.capnp";
using Objects = import "/objects.capnp";
using Accounts = import "/objects/accounts.capnp";
using Files = import "/objects/files.capnp";
using Shareables = import "/objects/shareables.capnp";
using Cryptography = import "/objects/cryptography.capnp";

# What changed on a board after a cursor.
struct BoardChanges {
  board @0 :Text;
  entries @1 :List(BoardEntry);
  items @2 :List(BoardItemView);
  cursor @3 :Int64;
  more @4 :Bool;
}

# The content of a board post or comment, whose hash its item signs.
struct BoardContent {
  title @0 :Text;
  text @1 :Text;
  html @2 :Text;
  items @3 :List(Shareables.Shareable);
  alias @4 :Objects.Alias;
  folder @5 :Text;
}

# Where a reader of a board's changes stands.
struct BoardCursor {
  board @0 :Text;
  after @1 :Int64;
}

# A signed entry of a board's log.
struct BoardEntry {
  board @0 :Text;
  seq @1 :Int64;
  prev @2 :Data;
  type @3 :Enums.BoardEntryType;
  hasType @4 :Bool;
  actor @5 :Text;
  target @6 :Text;
  role @7 :SpaceEnums.SpaceRole;
  hasRole @8 :Bool;
  permissions @9 :List(SpaceEnums.SpacePermission);
  settings @10 :BoardSettings;
  itemUuid @11 :Core.Uuid;
  until @12 :Int64;
  time @13 :Int64;
  signer @14 :Cryptography.TypedKey;
  signature @15 :Data;
  epochKeys @16 :Data;
}

# A board as its server describes it.
struct BoardInfo {
  board @0 :Text;
  type @1 :Enums.BoardType;
  hasType @2 :Bool;
  settings @3 :BoardSettings;
  owner @4 :Text;
  admins @5 :Int32;
  posts @6 :Int64;
  logHead @7 :Accounts.AccountLogHead;
  created @8 :Int64;
  deleted @9 :Bool;
}

# A signed post, comment, edit, deletion or file of a board.
struct BoardItem {
  board @0 :Text;
  itemUuid @1 :Core.Uuid;
  type @2 :Enums.BoardItemType;
  hasType @3 :Bool;
  parentUuid @4 :Core.Uuid;
  rootUuid @5 :Core.Uuid;
  author @6 :Text;
  contentSha256 @7 :Data;
  time @8 :Int64;
  signer @9 :Cryptography.TypedKey;
  signature @10 :Data;
}

# A board item with its content, its latest edit and its standing.
struct BoardItemView {
  item @0 :BoardItem;
  content @1 :BoardContent;
  edit @2 :BoardItem;
  score @3 :Int64;
  upvotes @4 :Int64;
  downvotes @5 :Int64;
  comments @6 :Int64;
  depth @7 :Int32;
  pinned @8 :Bool;
  locked @9 :Bool;
  removed @10 :Bool;
  deleted @11 :Bool;
  modseq @12 :Int64;
  withheld @13 :Bool;
}

# The settings of a board.
struct BoardSettings {
  title @0 :Text;
  description @1 :Text;
  posting @2 :SpaceEnums.SpacePosting;
  hasPosting @3 :Bool;
  comments @4 :Bool;
  votes @5 :Bool;
  media @6 :Bool;
  remote @7 :Bool;
  listed @8 :Bool;
  cleanup @9 :Int64;
  picture @10 :Files.FileReference;
  newcomerWait @11 :Int32;
}

# A signed vote on a board item.
struct BoardVote {
  board @0 :Text;
  itemUuid @1 :Core.Uuid;
  voter @2 :Text;
  value @3 :Int32;
  time @4 :Int64;
  signer @5 :Cryptography.TypedKey;
  signature @6 :Data;
}