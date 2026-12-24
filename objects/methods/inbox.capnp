@0x8c2e4f78fdd61701;

using Core = import "/core.capnp";
using Error = Core.Error;
using Objects = import "/objects.capnp";
using Inbox = import "/objects/inbox.capnp";
using Contacts = import "/objects/contacts.capnp";

struct InboxAckParameters {
  position @0 :Int64;
}

struct InboxAckResults {
  result @0 :Bool;
  error @1 :Error;
}

struct InboxDeleteParameters {
  itemUuids @0 :List(Core.Uuid);
}

struct InboxDeleteResults {
  result @0 :List(Inbox.InboxChange);
  error @1 :Error;
}

struct InboxDeliverParameters {
  deliveries @0 :List(Inbox.Delivery);
}

struct InboxDeliverResults {
  result @0 :List(Inbox.DeliveryResult);
  error @1 :Error;
}

struct InboxDismissAlertsParameters {
  itemUuids @0 :List(Core.Uuid);
}

struct InboxDismissAlertsResults {
  result @0 :Bool;
  error @1 :Error;
}

struct InboxGetParameters {
  itemUuids @0 :List(Core.Uuid);
}

struct InboxGetResults {
  result @0 :List(Inbox.InboxBody);
  error @1 :Error;
}

struct InboxGetSettingsParameters {
}

struct InboxGetSettingsResults {
  result @0 :Inbox.InboxSettings;
  error @1 :Error;
}

struct InboxListDeliveriesParameters {
  deliveryUuids @0 :List(Core.Uuid);
}

struct InboxListDeliveriesResults {
  result @0 :List(Inbox.DeliveryResult);
  error @1 :Error;
}

struct InboxListParameters {
  after @0 :Int64;
  hasAfter @1 :Bool;
  limit @2 :Int32;
  hasLimit @3 :Bool;
}

struct InboxListResults {
  result @0 :Objects.CursorPageOfInboxItem;
  error @1 :Error;
}

struct InboxRequestParameters {
  recipient @0 :Text;
  pass @1 :Contacts.ReachPass;
  note @2 :Text;
}

struct InboxRequestResults {
  result @0 :Bool;
  error @1 :Error;
}

struct InboxSendParameters {
  deliveries @0 :List(Inbox.Delivery);
}

struct InboxSendResults {
  result @0 :List(Inbox.DeliveryResult);
  error @1 :Error;
}

struct InboxSetSettingsParameters {
  message @0 :Bool;
  share @1 :Bool;
  invitation @2 :Bool;
  notification @3 :Bool;
  retention @4 :Int64;
  hasRetention @5 :Bool;
  bots @6 :Bool;
  hasBots @7 :Bool;
}

struct InboxSetSettingsResults {
  result @0 :Inbox.InboxSettings;
  error @1 :Error;
}
struct InboxSendAlertParameters {
  delivery @0 :Inbox.Delivery;
}

struct InboxSendAlertResults {
  result @0 :Bool;
  error @1 :Error;
}
