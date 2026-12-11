@0xeea5f849b6ae9d94;

using Core = import "/core.capnp";
using Error = Core.Error;
using Chats = import "/objects/chats.capnp";

struct ReportsCreateParameters {
  reason @0 :Text;
  note @1 :Text;
  space @2 :Text;
  itemUuid @3 :Core.Uuid;
  mail @4 :Data;
  message @5 :Chats.ChatMessage;
  content @6 :Data;
  host @7 :Text;
  link @8 :Text;
}

struct ReportsCreateResults {
  result @0 :Bool;
  error @1 :Error;
}
