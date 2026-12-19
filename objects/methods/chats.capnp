@0x9d98211efc9ba778;

using Core = import "/core.capnp";
using Error = Core.Error;
using Objects = import "/objects.capnp";
using Methods = import "/objects/methods.capnp";
using Chats = import "/objects/chats.capnp";
using Contacts = import "/objects/contacts.capnp";
using Spaces = import "/objects/spaces.capnp";

struct ChatsAckParameters {
  position @0 :Int64;
}

struct ChatsAckResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ChatsAdmitDirectParameters {
  recipient @0 :Text;
  sender @1 :Text;
  chatUuid @2 :Core.Uuid;
  aliasKey @3 :Text;
  grant @4 :Contacts.TrustGrant;
}

struct ChatsAdmitDirectResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ChatsAppendParameters {
  chat @0 :Text;
  entries @1 :List(Chats.ChatEntry);
  picture @2 :Data;
}

struct ChatsAppendResults {
  result @0 :Chats.ChatInfo;
  error @1 :Error;
}

struct ChatsCloseDirectParameters {
  chatUuid @0 :Core.Uuid;
}

struct ChatsCloseDirectResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ChatsCreateParameters {
  entry @0 :Chats.ChatEntry;
}

struct ChatsCreateResults {
  result @0 :Chats.ChatInfo;
  error @1 :Error;
}

struct ChatsDeleteRequestParameters {
  chat @0 :Text;
  address @1 :Text;
}

struct ChatsDeleteRequestResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ChatsDeliverParameters {
  deliveries @0 :List(Chats.DirectDelivery);
}

struct ChatsDeliverResults {
  result @0 :List(Chats.DirectChatResult);
  error @1 :Error;
}

struct ChatsDeliverSignalParameters {
  signals @0 :List(Chats.DirectSignal);
}

struct ChatsDeliverSignalResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ChatsGetLogParameters {
  chat @0 :Text;
  after @1 :Int64;
  hasAfter @2 :Bool;
  limit @3 :Int32;
  hasLimit @4 :Bool;
}

struct ChatsGetLogResults {
  result @0 :List(Chats.ChatEntry);
  error @1 :Error;
}

struct ChatsGetMessagesParameters {
  chat @0 :Text;
  messageUuids @1 :List(Core.Uuid);
}

struct ChatsGetMessagesResults {
  result @0 :List(Chats.ChatMessageView);
  error @1 :Error;
}

struct ChatsJoinParameters {
  change @0 :Chats.ChatRosterChange;
}

struct ChatsJoinResults {
  result @0 :Chats.ChatInfo;
  error @1 :Error;
}

struct ChatsLeaveParameters {
  change @0 :Chats.ChatRosterChange;
}

struct ChatsLeaveResults {
  result @0 :Chats.ChatInfo;
  error @1 :Error;
}

struct ChatsListChangesParameters {
  cursors @0 :List(Chats.ChatCursor);
  limit @1 :Int32;
  hasLimit @2 :Bool;
}

struct ChatsListChangesResults {
  result @0 :List(Chats.ChatChanges);
  error @1 :Error;
}

struct ChatsListDirectoryParameters {
  query @0 :Text;
  page @1 :Methods.PageQuery;
}

struct ChatsListDirectoryResults {
  result @0 :Objects.PageOfChatInfo;
  error @1 :Error;
}

struct ChatsListDirectParameters {
}

struct ChatsListDirectResults {
  result @0 :List(Chats.DirectChatInfo);
  error @1 :Error;
}

struct ChatsListFilesParameters {
  chat @0 :Text;
  before @1 :Int64;
  hasBefore @2 :Bool;
  limit @3 :Int32;
  hasLimit @4 :Bool;
}

struct ChatsListFilesResults {
  result @0 :List(Chats.ChatMessageView);
  error @1 :Error;
}

struct ChatsListHistoryParameters {
  chat @0 :Text;
  before @1 :Int64;
  hasBefore @2 :Bool;
  after @3 :Int64;
  hasAfter @4 :Bool;
  limit @5 :Int32;
  hasLimit @6 :Bool;
}

struct ChatsListHistoryResults {
  result @0 :List(Chats.ChatMessageView);
  error @1 :Error;
}

struct ChatsListMembersParameters {
  chat @0 :Text;
  page @1 :Methods.PageQuery;
}

struct ChatsListMembersResults {
  result @0 :Objects.PageOfPeerAddress;
  error @1 :Error;
}

struct ChatsListRequestsParameters {
  chat @0 :Text;
  page @1 :Int32;
  hasPage @2 :Bool;
}

struct ChatsListRequestsResults {
  result @0 :Objects.PageOfJoinRequest;
  error @1 :Error;
}

struct ChatsListRosterHistoryParameters {
  chat @0 :Text;
  before @1 :Int64;
  hasBefore @2 :Bool;
  limit @3 :Int32;
  hasLimit @4 :Bool;
}

struct ChatsListRosterHistoryResults {
  result @0 :List(Chats.ChatRosterBatch);
  error @1 :Error;
}

struct ChatsOpenDirectParameters {
  chatUuid @0 :Core.Uuid;
  peer @1 :Text;
  alias @2 :Text;
  grant @3 :Contacts.TrustGrant;
  accept @4 :Bool;
  hasAccept @5 :Bool;
}

struct ChatsOpenDirectResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ChatsRequestJoinParameters {
  chat @0 :Text;
  note @1 :Text;
}

struct ChatsRequestJoinResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ChatsResolveParameters {
  chat @0 :Text;
}

struct ChatsResolveResults {
  result @0 :Chats.ChatInfo;
  error @1 :Error;
}

struct ChatsSendDirectParameters {
  envelopes @0 :List(Chats.ChatEnvelope);
}

struct ChatsSendDirectResults {
  result @0 :List(Chats.DirectChatResult);
  error @1 :Error;
}

struct ChatsSendParameters {
  chat @0 :Text;
  message @1 :Chats.ChatMessage;
  content @2 :Data;
}

struct ChatsSendResults {
  result @0 :Chats.ChatMessageView;
  error @1 :Error;
}

struct ChatsSignalParameters {
  chat @0 :Text;
  chatUuid @1 :Core.Uuid;
  type @2 :Text;
  sealed @3 :Data;
  proof @4 :Spaces.SpaceProof;
}

struct ChatsSignalResults {
  result @0 :Bool;
  error @1 :Error;
}