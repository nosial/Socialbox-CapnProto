@0xfedb1db66a2985ad;

# The type of a board log entry.
enum BoardEntryType {
  unknown @0;
  create @1;
  settings @2;
  role @3;
  invite @4;
  join @5;
  leave @6;
  ban @7;
  unban @8;
  removeItem @9;
  restoreItem @10;
  pin @11;
  unpin @12;
  lock @13;
  unlock @14;
  rekey @15;
  transfer @16;
  withdraw @17;
  decline @18;
  purge @19;
  delete @20;
  mute @21;
  unmute @22;
}

# The type of a board.
enum BoardType {
  unknown @0;
  personal @1;
  community @2;
  private @3;
}

# The type of a board item.
enum BoardItemType {
  unknown @0;
  post @1;
  comment @2;
  edit @3;
  delete @4;
  file @5;
}

# The order of a board's posts.
enum BoardSort {
  new @0;
  top @1;
  hot @2;
}