@0xa7843467ae99ceac;

# The formatting of a span of a chat message.
enum ChatEntityType {
  unknown @0;
  bold @1;
  italic @2;
  code @3;
  pre @4;
  link @5;
  mention @6;
  command @7;
}

# The type of a chat log entry.
enum ChatEntryType {
  unknown @0;
  create @1;
  settings @2;
  role @3;
  transfer @4;
  invite @5;
  withdraw @6;
  decline @7;
  join @8;
  leave @9;
  ban @10;
  unban @11;
  pin @12;
  unpin @13;
  removeMessage @14;
  restoreMessage @15;
  rekey @16;
  purge @17;
  delete @18;
  mute @19;
  unmute @20;
}

# The type of a chat message.
enum ChatMessageType {
  unknown @0;
  message @1;
  edit @2;
  delete @3;
  reaction @4;
  read @5;
  join @6;
  rekey @7;
  call @8;
}

# The type of a change of a chat's roster.
enum ChatRosterEventType {
  unknown @0;
  join @1;
  leave @2;
}
