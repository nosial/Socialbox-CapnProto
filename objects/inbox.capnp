@0xcb4598c2accc8397;

using Core = import "/core.capnp";
using Enums = import "/enums/inbox.capnp";
using Objects = import "/objects.capnp";
using Accounts = import "/objects/accounts.capnp";
using Cryptography = import "/objects/cryptography.capnp";
using Contacts = import "/objects/contacts.capnp";
using Shareables = import "/objects/shareables.capnp";

# A sealed mail for one recipient.
struct Delivery {
  deliveryUuid @0 :Core.Uuid;
  recipient @1 :Text;
  generation @2 :Int64;
  key @3 :Cryptography.SealedKey;
  summary @4 :Data;
  body @5 :Data;
  category @6 :Enums.InboxCategory;
  hasCategory @7 :Bool;
  bot @8 :Bool;
  pass @9 :Contacts.ReachPass;
}

# Where one delivery stands.
struct DeliveryResult {
  deliveryUuid @0 :Core.Uuid;
  recipient @1 :Text;
  status @2 :Enums.DeliveryStatus;
  hasStatus @3 :Bool;
  error @4 :Int32;
  message @5 :Text;
  receipt @6 :InboxReceipt;
  updated @7 :Int64;
}

# The sealed body of an inbox item.
struct InboxBody {
  itemUuid @0 :Core.Uuid;
  body @1 :Data;
}

# An inbox item that changed, and its change position.
struct InboxChange {
  itemUuid @0 :Core.Uuid;
  modseq @1 :Int64;
}

# An item of a mailbox, with its sealed key and summary but not its body. An alert carries its body too.
struct InboxItem {
  itemUuid @0 :Core.Uuid;
  deliveryUuid @1 :Core.Uuid;
  generation @2 :Int64;
  key @3 :Cryptography.SealedKey;
  summary @4 :Data;
  bodySize @5 :Int64;
  origin @6 :Text;
  received @7 :Int64;
  modseq @8 :Int64;
  deleted @9 :Bool;
  category @10 :Enums.InboxCategory;
  hasCategory @11 :Bool;
  bot @12 :Bool;
  forgotten @13 :Bool;
  passUuid @14 :Core.Uuid;
  body @15 :Data;
  passScope @16 :Core.Uuid;
}

# The recipient server's signed receipt of a delivery.
struct InboxReceipt {
  recipient @0 :Text;
  deliveryUuid @1 :Core.Uuid;
  received @2 :Int64;
  hostKey @3 :Cryptography.TypedKey;
  signature @4 :Data;
  index @5 :Int32;
  size @6 :Int32;
  root @7 :Data;
  path @8 :List(Data);
}

# What a mailbox accepts, and how long it keeps it.
struct InboxSettings {
  message @0 :Bool;
  share @1 :Bool;
  invitation @2 :Bool;
  notification @3 :Bool;
  retention @4 :Int64;
  bots @5 :Bool;
}

# The sender server's signed stamp of a delivery, sealed with the summary.
struct InboxStamp {
  sender @0 :Text;
  recipient @1 :Text;
  deliveryUuid @2 :Core.Uuid;
  messageUuid @3 :Core.Uuid;
  category @4 :Enums.InboxCategory;
  hasCategory @5 :Bool;
  summarySha256 @6 :Data;
  bodySha256 @7 :Data;
  time @8 :Int64;
  witness @9 :Accounts.Witness;
  signer @10 :Cryptography.TypedKey;
  signature @11 :Data;
}

# The sealed body of a mail or typed inbox message.
struct Message {
  type @0 :Enums.InboxMessageType;
  hasType @1 :Bool;
  messageUuid @2 :Core.Uuid;
  threadUuid @3 :Core.Uuid;
  from @4 :Text;
  to @5 :List(Text);
  cc @6 :List(Text);
  bcc @7 :List(Text);
  subject @8 :Text;
  time @9 :Int64;
  inReplyToUuid @10 :Core.Uuid;
  referenceUuids @11 :List(Core.Uuid);
  content @12 :Core.Value;
  items @13 :List(Shareables.Shareable);
  aliases @14 :List(MessageAlias);
  standing @15 :Objects.Standing;
  passes @16 :List(Contacts.SharedPass);
}

# An alias a message speaks for, and its part in the message.
struct MessageAlias {
  role @0 :Enums.AliasRole;
  hasRole @1 :Bool;
  alias @2 :Objects.Alias;
}

# The sealed summary of an inbox item, which lists show without opening the body.
struct MessageSummary {
  type @0 :Enums.InboxMessageType;
  hasType @1 :Bool;
  from @2 :Text;
  subject @3 :Text;
  time @4 :Int64;
  snippet @5 :Text;
  attachments @6 :Int32;
  threadUuid @7 :Core.Uuid;
  messageUuid @8 :Core.Uuid;
  shared @9 :Enums.SharedCategory;
  hasShared @10 :Bool;
  pass @11 :Contacts.ReachPass;
  importance @12 :Enums.Importance;
  hasImportance @13 :Bool;
}