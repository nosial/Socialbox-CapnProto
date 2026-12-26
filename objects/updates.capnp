@0x9188a97c94a3ffd4;

using Objects = import "/objects.capnp";
using Boards = import "/objects/boards.capnp";
using Chats = import "/objects/chats.capnp";
using Contacts = import "/objects/contacts.capnp";
using Inbox = import "/objects/inbox.capnp";
using Spaces = import "/objects/spaces.capnp";
using Sync = import "/objects/sync.capnp";
using P2p = import "/objects/p2p.capnp";

# Pages of several update streams.
struct UpdateBatch {
  streams @0 :List(UpdatePage);
}

# A stream and the position to read it after.
struct UpdateCursor {
  stream @0 :Text;
  after @1 :Int64;
  hasAfter @2 :Bool;
  proof @3 :Spaces.SpaceProof;
  pass @4 :Contacts.ReachPass;
}

# What changed in one update stream after a position. Every stream has one item type, so the items are one member
# of the union, and none is an empty page.
struct UpdatePage {
  stream @0 :Text;
  after @1 :Int64;
  union {
    none @2 :Void;
    events @3 :List(Objects.Event);
    inboxItems @4 :List(Inbox.InboxItem);
    syncRecords @5 :List(Sync.SyncRecord);
    chatEnvelopes @6 :List(Chats.ChatEnvelope);
    chatChanges @7 :List(Chats.ChatChanges);
    boardChanges @8 :List(Boards.BoardChanges);
    sealedRecords @9 :List(Spaces.SealedRecord);
    p2pEnvelopes @16 :List(P2p.P2pEnvelope);
  }
  cursor @10 :Int64;
  more @11 :Bool;
  reset @12 :Bool;
  floor @13 :Int64;
  hasFloor @14 :Bool;
  signal @15 :Chats.ChatSignal;
}

# The streams and event types a session follows.
struct UpdateSelection {
  streams @0 :List(Text);
  types @1 :List(Text);
}

# The parameters of UpdateListener.push: one pushed page.
struct UpdatePush {
  page @0 :UpdatePage;
}