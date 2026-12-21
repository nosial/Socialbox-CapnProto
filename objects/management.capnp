@0xbe1eed9362c95fc0;

using Core = import "/core.capnp";
using Enums = import "/enums.capnp";
using Objects = import "/objects.capnp";

# What a server holds, as its administrators see it. Counts of function sets the server does not run are 0.
struct ManagementServerInfo {
  domain @0 :Text;
  capabilities @1 :List(Text);
  administrators @2 :List(Text);
  accounts @3 :Int64;
  pendingAccounts @4 :Int64;
  disabledAccounts @5 :Int64;
  bots @6 :Int64;
  sessions @7 :Int64;
  files @8 :Int64;
  fileBytes @9 :Int64;
  boards @10 :Int64;
  chats @11 :Int64;
  privateSpaces @12 :Int64;
  reports @13 :Int64;
  registration @14 :Bool;
  invitations @15 :Text;
  blocks @16 :Int64;
}

# A local account, as its server's administrators see it. Only public profile fields are shown.
struct ManagementAccountInfo {
  address @0 :Text;
  accountUuid @1 :Core.Uuid;
  status @2 :Enums.StandingStatus;
  hasStatus @3 :Bool;
  flags @4 :List(Enums.PeerFlag);
  information @5 :List(Objects.InformationField);
  owner @6 :Text;
  sessions @7 :Int64;
  usage @8 :List(Objects.UsageEntry);
  created @9 :Int64;
  updated @10 :Int64;
}

# A board or group chat hosted by the server. A private space shows only what the server holds of it.
struct ManagementSpaceInfo {
  address @0 :Text;
  privateSpace @1 :Bool;
  owner @2 :Text;
  listed @3 :Bool;
  count @4 :Int64;
  bytes @5 :Int64;
  withheld @6 :Bool;
  created @7 :Int64;
}

# A reported subject, with its reporters counted as the reports function set counts them.
struct ManagementReportInfo {
  subject @0 :Text;
  reporters @1 :Int64;
  reasons @2 :List(Text);
  created @3 :Int64;
  updated @4 :Int64;
}

# One reporter's report of a subject.
struct ManagementReportEntry {
  reporter @0 :Text;
  reason @1 :Text;
  note @2 :Text;
  created @3 :Int64;
}

# One action an administrator took.
struct ManagementLogEntry {
  entryUuid @0 :Core.Uuid;
  actor @1 :Text;
  method @2 :Text;
  target @3 :Text;
  detail @4 :Text;
  created @5 :Int64;
}

# An account of another domain, or a whole domain as host@domain, that the server refuses.
struct ManagementBlockEntry {
  subject @0 :Text;
  note @1 :Text;
  actor @2 :Text;
  created @3 :Int64;
}
