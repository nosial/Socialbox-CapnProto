@0x8993a8bd370fec0f;

# Where a delivery stands.
enum DeliveryStatus {
  unknown @0;
  queued @1;
  delivered @2;
  failed @3;
}

# The coarse class of an inbox item, which the server's accept switches act on.
enum InboxCategory {
  unknown @0;
  message @1;
  share @2;
  invitation @3;
  notification @4;
  system @5;
  alert @6;
}

# The type of an inbox message.
enum InboxMessageType {
  unknown @0;
  mail @1;
  share @2;
  boardInvite @3;
  boardRekey @4;
  notification @5;
  response @6;
  chatInvite @7;
  chatRekey @8;
  chatDecline @9;
  boardRequest @10;
  chatRequest @11;
  contactGrant @12;
  accountMoved @13;
  fileRequest @14;
  contactRequest @15;
  receipt @16;
  alert @17;
}

# What a message shares.
enum SharedCategory {
  unknown @0;
  files @1;
  media @2;
  contacts @3;
  links @4;
}

# The part an alias plays in a message.
enum AliasRole {
  unknown @0;
  from @1;
  to @2;
  cc @3;
  participant @4;
}

# How much a message matters, in its sender's word.
enum Importance {
  unknown @0;
  low @1;
  normal @2;
  high @3;
}
