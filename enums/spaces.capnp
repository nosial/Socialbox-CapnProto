@0xce04e367d95611ce;

# A role in a space.
enum SpaceRole {
  visitor @0;
  owner @1;
  admin @2;
  member @3;
  banned @4;
}

# A permission of a space administrator.
enum SpacePermission {
  unknown @0;
  post @1;
  moderate @2;
  ban @3;
  pin @4;
  settings @5;
  members @6;
  promote @7;
}

# Who may post in a space.
enum SpacePosting {
  owners @0;
  admins @1;
  members @2;
  everyone @3;
}

# How a space is joined.
enum SpaceJoin {
  invite @0;
  open @1;
}

# The class of a sealed record of a private space.
enum RecordClass {
  unknown @0;
  log @1;
  content @2;
}
