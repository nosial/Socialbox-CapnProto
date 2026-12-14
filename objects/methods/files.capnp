@0x87558b976aa163fa;

using Core = import "/core.capnp";
using Error = Core.Error;
using Objects = import "/objects.capnp";
using Methods = import "/objects/methods.capnp";
using Files = import "/objects/files.capnp";

struct FilesCompleteParameters {
  fileUuid @0 :Core.Uuid;
}

struct FilesCompleteResults {
  result @0 :Files.FileInfo;
  error @1 :Error;
}

struct FilesCreateParameters {
  chunkSize @0 :Int32;
  chunkCount @1 :Int64;
  finalSize @2 :Int32;
  container @3 :Text;
  containerProof @4 :Data;
}

struct FilesCreateResults {
  result @0 :Files.FileUpload;
  error @1 :Error;
}

struct FilesRehostParameters {
  fileUuid @0 :Core.Uuid;
  chunkSize @1 :Int32;
  chunkCount @2 :Int64;
  finalSize @3 :Int32;
  container @4 :Text;
  containerProof @5 :Data;
}

struct FilesRehostResults {
  result @0 :Files.FileUpload;
  error @1 :Error;
}

struct FilesDeleteParameters {
  fileUuids @0 :List(Core.Uuid);
}

struct FilesDeleteResults {
  result @0 :List(Core.Uuid);
  error @1 :Error;
}

struct FilesGetInfoParameters {
  fileUuid @0 :Core.Uuid;
}

struct FilesGetInfoResults {
  result @0 :Files.FileInfo;
  error @1 :Error;
}

struct FilesGetUploadParameters {
  fileUuid @0 :Core.Uuid;
}

struct FilesGetUploadResults {
  result @0 :Files.FileUpload;
  error @1 :Error;
}

struct FilesGrantParameters {
  fileUuid @0 :Core.Uuid;
  grantees @1 :List(Text);
  expires @2 :Int64;
  hasExpires @3 :Bool;
}

struct FilesGrantResults {
  result @0 :Bool;
  error @1 :Error;
}

struct FilesListGrantsParameters {
  fileUuid @0 :Core.Uuid;
}

struct FilesListGrantsResults {
  result @0 :List(Files.FileGrant);
  error @1 :Error;
}

struct FilesListParameters {
  page @0 :Methods.PageQuery;
  container @1 :Text;
}

struct FilesListResults {
  result @0 :Objects.PageOfFileInfo;
  error @1 :Error;
}

struct FilesOpenParameters {
  fileUuid @0 :Core.Uuid;
  containerProof @1 :Data;
}

struct FilesOpenResults {
  result @0 :Files.FileDownload;
  error @1 :Error;
}

struct FilesRevokeParameters {
  fileUuid @0 :Core.Uuid;
  grantees @1 :List(Text);
}

struct FilesRevokeResults {
  result @0 :Bool;
  error @1 :Error;
}