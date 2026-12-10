@0xdba3f76ddc9ff199;

using Core = import "/core.capnp";
using Enums = import "/enums/files.capnp";
using Transfers = import "/objects/transfer.capnp";

# A file and the transfer that downloads it.
struct FileDownload {
  file @0 :FileInfo;
  transfer @1 :Transfers.Transfer;
}

# A peer a file is shared with.
struct FileGrant {
  grantee @0 :Text;
  created @1 :Int64;
  expires @2 :Int64;
}

# A hosted file as its server describes it.
struct FileInfo {
  fileUuid @0 :Core.Uuid;
  owner @1 :Text;
  container @2 :Text;
  chunkSize @3 :Int32;
  chunkCount @4 :Int64;
  finalSize @5 :Int32;
  sealedSize @6 :Int64;
  status @7 :Enums.FileStatus;
  hasStatus @8 :Bool;
  created @9 :Int64;
  completed @10 :Int64;
  published @11 :Bool;
  items @12 :List(Core.Uuid);
}

# Where a file is and the key that opens it.
struct FileReference {
  location @0 :Text;
  fileUuid @1 :Core.Uuid;
  key @2 :Data;
  name @3 :Text;
  contentType @4 :Text;
  size @5 :Int64;
  chunkSize @6 :Int32;
}

# A file being uploaded, the transfer that uploads it and the chunks it still misses.
struct FileUpload {
  file @0 :FileInfo;
  transfer @1 :Transfers.Transfer;
  missing @2 :List(Int64);
  missingCount @3 :Int64;
}
